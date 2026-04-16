import SwiftUI

struct CategoryDetailSheet: View {
    let section: TopicSection
    let onSelectItem: (TopicItem) -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            // Colored header matching original CategoryTileItemView (140pt)
            ZStack(alignment: .topLeading) {
                Rectangle()
                    .fill(section.color)

                VStack(alignment: .leading) {
                    HStack {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundStyle(.white.opacity(0.9))
                        }
                        .buttonStyle(.plain)

                        Spacer()
                    }
                    .padding(.top, 16)
                    .padding(.leading, 16)

                    Text(section.title)
                        .font(.system(size: 25, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.leading, 16)

                    Spacer()
                }

                // Icon in bottom-right
                Image(systemName: section.systemImage)
                    .font(.system(size: 36))
                    .foregroundStyle(.white.opacity(0.8))
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                    .padding(.trailing, 16)
                    .padding(.bottom, 16)
            }
            .frame(height: 140)

            // Item list
            List {
                if let subtitle = section.subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                ForEach(section.items) { item in
                    Button {
                        onSelectItem(item)
                    } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.title)
                                .foregroundStyle(.primary)
                            if let subtitle = item.subtitle {
                                Text(subtitle)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(2)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .frame(width: 450, height: 500)
    }
}
