import SwiftUI

struct AlgorithmsTabView: View {
    @State private var selection: TopicItem?
    @State private var searchText = ""
    @State private var selectedCategory: TopicSection?

    // Category tile order matches original app
    private let tileCategories: [TopicSection] = [
        AlgorithmData.gettingStartedSection,
        AlgorithmData.searchingSection,
        AlgorithmData.machineLearningSection,
        AlgorithmData.mathSection,
        AlgorithmData.stringSearchSection,
        AlgorithmData.sortingSection,
        AlgorithmData.compressionSection,
        AlgorithmData.miscSection,
    ]

    var body: some View {
        NavigationSplitView {
            List(selection: $selection) {
                if searchText.isEmpty {
                    mainContent
                } else {
                    searchResults
                }
            }
            .searchable(text: $searchText, prompt: "Search Algorithms")
            .navigationTitle("Algorithms")
        } detail: {
            detailView
        }
        .navigationSplitViewColumnWidth(min: 250, ideal: 300, max: 400)
        .sheet(item: $selectedCategory) { category in
            CategoryDetailSheet(section: category) { item in
                selectedCategory = nil
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    selection = item
                }
            }
        }
    }

    // MARK: - Main Content

    @ViewBuilder
    private var mainContent: some View {
        // First section: category tiles + introduction items (no header, matches original)
        Section {
            categoryTilesRow
                .listRowSeparator(.hidden)

            ForEach(AlgorithmData.introductionSection.items) { item in
                introRow(for: item)
                    .tag(item)
            }
        }

        // Remaining algorithm sections with headers
        ForEach(AlgorithmData.sections.dropFirst()) { section in
            Section {
                if let subtitle = section.subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .listRowSeparator(.hidden)
                }
                ForEach(section.items) { item in
                    algorithmRow(for: item)
                        .tag(item)
                }
            } header: {
                Text(section.title.uppercased())
            }
        }
    }

    // MARK: - Category Tiles

    private var categoryTilesRow: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(tileCategories) { section in
                    CategoryTileView(
                        title: section.title,
                        systemImage: section.systemImage,
                        color: section.color
                    )
                    .onTapGesture {
                        selectedCategory = section
                    }
                }
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 4)
        }
        .listRowInsets(EdgeInsets(top: 4, leading: 0, bottom: 4, trailing: 0))
    }

    // MARK: - Intro Row (with icon)

    private func introRow(for item: TopicItem) -> some View {
        HStack(spacing: 14) {
            if let image = item.systemImage {
                Image(systemName: image)
                    .font(.system(size: 18))
                    .foregroundStyle(Color.amethyst)
                    .frame(width: 36, height: 36)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .lineLimit(2)
                if let subtitle = item.subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
            }
        }
    }

    // MARK: - Algorithm Row

    private func algorithmRow(for item: TopicItem) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(item.title)
                .lineLimit(2)
            if let subtitle = item.subtitle {
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
    }

    // MARK: - Search Results (with colored indicator dots)

    @ViewBuilder
    private var searchResults: some View {
        let results = filteredResults
        if results.isEmpty {
            ContentUnavailableView.search(text: searchText)
        } else {
            ForEach(groupedResults(results), id: \.section.id) { group in
                Section(group.section.title) {
                    ForEach(group.items) { item in
                        HStack(spacing: 12) {
                            Circle()
                                .fill(group.section.color)
                                .frame(width: 12, height: 12)
                                .shadow(color: group.section.color.opacity(0.5), radius: 4)
                            Text(item.title)
                                .lineLimit(2)
                        }
                        .tag(item)
                    }
                }
            }
        }
    }

    // MARK: - Detail View

    @ViewBuilder
    private var detailView: some View {
        if let item = selection {
            MarkdownDetailView(item: item)
        } else {
            VStack(spacing: 16) {
                Image(systemName: "book.closed.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(.tertiary)
                Text("Select a topic")
                    .font(.title2)
                    .foregroundStyle(.secondary)
                Text("Choose an algorithm from the sidebar")
                    .font(.body)
                    .foregroundStyle(.tertiary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    // MARK: - Search Helpers

    private var filteredResults: [TopicItem] {
        let query = searchText.lowercased()
        return AlgorithmData.sections.flatMap(\.items).filter { item in
            item.title.lowercased().contains(query) ||
            (item.subtitle?.lowercased().contains(query) ?? false)
        }
    }

    private struct GroupedResult {
        let section: TopicSection
        let items: [TopicItem]
    }

    private func groupedResults(_ items: [TopicItem]) -> [GroupedResult] {
        AlgorithmData.sections.compactMap { section in
            let matched = items.filter { item in
                section.items.contains(where: { $0.id == item.id })
            }
            guard !matched.isEmpty else { return nil }
            return GroupedResult(section: section, items: matched)
        }
    }
}
