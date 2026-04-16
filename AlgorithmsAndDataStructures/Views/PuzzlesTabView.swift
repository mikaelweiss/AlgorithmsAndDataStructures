import SwiftUI

struct PuzzlesTabView: View {
    @State private var selection: TopicItem?

    var body: some View {
        NavigationSplitView {
            List(selection: $selection) {
                Section {
                    Text(PuzzleData.sectionInfo)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .listRowSeparator(.hidden)
                }

                Section {
                    ForEach(PuzzleData.puzzles) { item in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.title)
                                .lineLimit(2)
                            if let subtitle = item.subtitle {
                                Text(subtitle)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(3)
                            }
                        }
                        .tag(item)
                    }
                }
            }
            .navigationTitle("Puzzles")
        } detail: {
            if let item = selection {
                MarkdownDetailView(item: item)
            } else {
                VStack(spacing: 16) {
                    Image(systemName: "puzzlepiece.fill")
                        .font(.system(size: 56))
                        .foregroundStyle(.tertiary)
                    Text("Select a puzzle")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                    Text("Choose a puzzle from the sidebar")
                        .font(.body)
                        .foregroundStyle(.tertiary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .navigationSplitViewColumnWidth(min: 250, ideal: 300, max: 400)
    }
}
