import SwiftUI
import WebKit

// MARK: - Detail View

struct MarkdownDetailView: View {
    let item: TopicItem
    @State private var markdown: String?
    @State private var isLoading = true
    @State private var errorMessage: String?

    var body: some View {
        ZStack {
            if isLoading {
                VStack(spacing: 12) {
                    ProgressView()
                        .controlSize(.large)
                    Text("Loading...")
                        .foregroundStyle(.secondary)
                }
            } else if let markdown {
                MarkdownWebView(markdown: markdown)
            } else if let errorMessage {
                VStack(spacing: 12) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                    Text(errorMessage)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle(item.title)
        .task(id: item.id) {
            await loadMarkdown()
        }
    }

    private func loadMarkdown() async {
        isLoading = true
        errorMessage = nil
        markdown = nil

        guard !item.resourceUrl.isEmpty, let url = URL(string: item.resourceUrl) else {
            errorMessage = "No documentation available for this topic."
            isLoading = false
            return
        }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            markdown = String(data: data, encoding: .utf8)
            isLoading = false
        } catch {
            errorMessage = "Failed to load: \(error.localizedDescription)"
            isLoading = false
        }
    }
}

// MARK: - WKWebView Wrapper

struct MarkdownWebView: NSViewRepresentable {
    let markdown: String

    func makeNSView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = context.coordinator
        webView.setValue(false, forKey: "drawsBackground")
        loadHTML(in: webView)
        return webView
    }

    func updateNSView(_ webView: WKWebView, context: Context) {
        loadHTML(in: webView)
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    private func loadHTML(in webView: WKWebView) {
        let base64 = Data(markdown.utf8).base64EncodedString()
        let html = """
        <!DOCTYPE html>
        <html>
        <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <script src="https://cdn.jsdelivr.net/npm/marked/marked.min.js"></script>
        <style>
            :root { color-scheme: light dark; }
            body {
                font-family: -apple-system, BlinkMacSystemFont, "Helvetica Neue", sans-serif;
                line-height: 1.7;
                padding: 32px 40px;
                max-width: 820px;
                margin: 0 auto;
                font-size: 15px;
            }
            @media (prefers-color-scheme: light) {
                body { color: #1d1d1f; background: #ffffff; }
                a { color: #0066cc; }
                code { background: #f5f5f7; }
                pre { background: #f5f5f7; border: 1px solid #e5e5e7; }
                blockquote { border-left: 4px solid #d1d1d6; color: #6e6e73; }
                table th { background: #f5f5f7; }
                table td, table th { border: 1px solid #d1d1d6; }
                hr { border-color: #e5e5e7; }
            }
            @media (prefers-color-scheme: dark) {
                body { color: #f5f5f7; background: #1e1e1e; }
                a { color: #6cb6ff; }
                code { background: #2c2c2e; }
                pre { background: #2c2c2e; border: 1px solid #3a3a3c; }
                blockquote { border-left: 4px solid #48484a; color: #98989d; }
                table th { background: #2c2c2e; }
                table td, table th { border: 1px solid #3a3a3c; }
                hr { border-color: #3a3a3c; }
            }
            code {
                font-family: "SF Mono", Menlo, Monaco, monospace;
                font-size: 0.88em;
                padding: 2px 6px;
                border-radius: 5px;
            }
            pre {
                border-radius: 8px;
                padding: 16px;
                overflow-x: auto;
            }
            pre code {
                background: none;
                padding: 0;
                border: none;
                font-size: 0.85em;
                line-height: 1.5;
            }
            img { max-width: 100%; border-radius: 8px; }
            h1 { font-size: 1.8em; margin-top: 1.5em; }
            h2 { font-size: 1.4em; margin-top: 1.4em; }
            h3 { font-size: 1.15em; margin-top: 1.3em; }
            blockquote {
                margin: 1em 0;
                padding: 0.5em 1em;
            }
            table { border-collapse: collapse; margin: 1em 0; }
            th, td { padding: 8px 14px; text-align: left; }
            hr { border: none; border-top: 1px solid; margin: 2em 0; }
        </style>
        </head>
        <body>
        <div id="content"></div>
        <script>
            try {
                const md = decodeURIComponent(escape(atob('\(base64)')));
                document.getElementById('content').innerHTML = marked.parse(md);
            } catch(e) {
                document.getElementById('content').innerHTML = '<p>Error rendering markdown.</p>';
            }
        </script>
        </body>
        </html>
        """
        webView.loadHTMLString(html, baseURL: nil)
    }

    class Coordinator: NSObject, WKNavigationDelegate {
        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            if navigationAction.navigationType == .linkActivated,
               let url = navigationAction.request.url {
                NSWorkspace.shared.open(url)
                decisionHandler(.cancel)
            } else {
                decisionHandler(.allow)
            }
        }
    }
}
