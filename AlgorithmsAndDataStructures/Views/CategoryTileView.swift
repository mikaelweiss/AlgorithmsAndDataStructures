import SwiftUI

struct CategoryTileView: View {
    let title: String
    let systemImage: String
    let color: Color

    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 11)
                .fill(color)
                .shadow(color: Color.gray.opacity(0.7), radius: 10)

            VStack {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .minimumScaleFactor(0.3)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 12)
                    .padding(.leading, 12)

                Spacer()

                Image(systemName: systemImage)
                    .font(.system(size: 28))
                    .foregroundStyle(.white.opacity(0.9))
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding(.trailing, 12)
                    .padding(.bottom, 12)
            }
        }
        .frame(width: 140, height: 120)
        .contentShape(Rectangle())
        .cursor(.pointingHand)
    }
}

// MARK: - Cursor helper for macOS

private extension View {
    func cursor(_ cursor: NSCursor) -> some View {
        onHover { inside in
            if inside {
                cursor.push()
            } else {
                NSCursor.pop()
            }
        }
    }
}
