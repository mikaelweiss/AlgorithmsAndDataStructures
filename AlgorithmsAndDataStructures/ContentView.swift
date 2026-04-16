import SwiftUI

struct ContentView: View {
    @State private var selection: SidebarSelection?
    @State private var searchText = ""

    var body: some View {
        NavigationSplitView {
            sidebar
        } detail: {
            detailView
        }
        .navigationSplitViewColumnWidth(min: 250, ideal: 300, max: 400)
    }

    // MARK: - Sidebar

    @ViewBuilder
    private var sidebar: some View {
        List(selection: $selection) {
            if searchText.isEmpty {
                algorithmSections
                dataStructureSections
                puzzlesSection
                aboutSection
            } else {
                searchResults
            }
        }
        .searchable(text: $searchText, prompt: "Search topics")
        .navigationTitle("Topics")
    }

    // MARK: - Algorithms

    @ViewBuilder
    private var algorithmSections: some View {
        Section("Algorithms") {
            ForEach(AlgorithmData.sections) { section in
                DisclosureGroup {
                    ForEach(section.items) { item in
                        sidebarRow(for: item)
                    }
                } label: {
                    Label {
                        Text(section.title)
                    } icon: {
                        Circle()
                            .fill(section.color)
                            .frame(width: 10, height: 10)
                    }
                }
            }
        }
    }

    // MARK: - Data Structures

    @ViewBuilder
    private var dataStructureSections: some View {
        Section("Data Structures") {
            ForEach(DataStructureData.sections) { section in
                DisclosureGroup {
                    ForEach(section.items) { item in
                        sidebarRow(for: item)
                    }
                } label: {
                    Label {
                        Text(section.title)
                    } icon: {
                        Circle()
                            .fill(section.color)
                            .frame(width: 10, height: 10)
                    }
                }
            }
        }
    }

    // MARK: - Puzzles

    @ViewBuilder
    private var puzzlesSection: some View {
        Section("Puzzles") {
            ForEach(PuzzleData.puzzles) { item in
                sidebarRow(for: item)
            }
        }
    }

    // MARK: - About

    @ViewBuilder
    private var aboutSection: some View {
        Section {
            Label("About", systemImage: "info.circle")
                .tag(SidebarSelection.about)
        }
    }

    // MARK: - Search Results

    @ViewBuilder
    private var searchResults: some View {
        let results = filteredItems
        if results.isEmpty {
            ContentUnavailableView.search(text: searchText)
        } else {
            ForEach(results) { item in
                sidebarRow(for: item)
            }
        }
    }

    // MARK: - Row

    private func sidebarRow(for item: TopicItem) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(item.title)
                .lineLimit(2)
            if let subtitle = item.subtitle, !searchText.isEmpty {
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
        .tag(SidebarSelection.topic(item))
    }

    // MARK: - Detail

    @ViewBuilder
    private var detailView: some View {
        switch selection {
        case .topic(let item):
            MarkdownDetailView(item: item)
        case .about:
            AboutView()
        case nil:
            welcomeView
        }
    }

    private var welcomeView: some View {
        VStack(spacing: 16) {
            Image(systemName: "book.closed.fill")
                .font(.system(size: 56))
                .foregroundStyle(.tertiary)
            Text("Select a topic")
                .font(.title2)
                .foregroundStyle(.secondary)
            Text("Choose an algorithm, data structure, or puzzle from the sidebar")
                .font(.body)
                .foregroundStyle(.tertiary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Search

    private var filteredItems: [TopicItem] {
        let query = searchText.lowercased()
        return allItems.filter { item in
            item.title.lowercased().contains(query) ||
            (item.subtitle?.lowercased().contains(query) ?? false)
        }
    }

    private var allItems: [TopicItem] {
        AlgorithmData.sections.flatMap(\.items) +
        DataStructureData.sections.flatMap(\.items) +
        PuzzleData.puzzles
    }
}
