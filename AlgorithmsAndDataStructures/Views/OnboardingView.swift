import SwiftUI

struct OnboardingView: View {
    let onDismiss: () -> Void

    var body: some View {
        VStack(spacing: 36) {
            // Title: "Welcome to " (gray) + "Algorithms" (coral)
            (Text("Welcome to ")
                .font(.system(size: 36, weight: .black))
                .foregroundColor(.secondary)
             +
             Text("Algorithms")
                .font(.system(size: 36, weight: .black))
                .foregroundColor(Color.coral)
            )

            Text("Great documentation for Data Structures and Algorithms in Swift 5.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            VStack(alignment: .leading, spacing: 24) {
                onboardingItem(
                    icon: "function",
                    text: "View tutorials on over 50 computer science algorithms, as well as implementations."
                )
                onboardingItem(
                    icon: "square.stack.3d.up.fill",
                    text: "Check out examples of arrays, queues, lists, trees and hashes implemented in Swift!"
                )
                onboardingItem(
                    icon: "brain",
                    text: "Sourced from Raywenderlich.com's Algorithm Club, these Markdown resources are fetched from the github repository."
                )
            }

            Button {
                onDismiss()
            } label: {
                Text("Continue")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(Color.coral, in: RoundedRectangle(cornerRadius: 6))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 48)
        .padding(.vertical, 32)
        .frame(width: 500, height: 520)
    }

    private func onboardingItem(icon: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundStyle(Color.coral)
                .frame(width: 40, height: 40)

            Text(text)
                .font(.body)
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
