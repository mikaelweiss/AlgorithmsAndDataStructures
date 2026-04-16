import SwiftUI

struct AboutView: View {
    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "book.closed.fill")
                .font(.system(size: 72))
                .foregroundStyle(.linearGradient(
                    colors: [.coral, .newOrange],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))

            Text("Algorithms & Data Structures")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("A reference companion for the Swift Algorithm Club")
                .font(.title3)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Divider()
                .frame(width: 200)

            VStack(spacing: 8) {
                Text("All content sourced from the open-source")
                    .foregroundStyle(.secondary)
                Link("Swift Algorithm Club on GitHub",
                     destination: URL(string: "https://github.com/raywenderlich/swift-algorithm-club")!)
                    .font(.body.weight(.medium))
            }

            Spacer()

            Text("Version 2.0")
                .font(.caption)
                .foregroundStyle(.tertiary)
                .padding(.bottom, 24)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle("About")
    }
}
