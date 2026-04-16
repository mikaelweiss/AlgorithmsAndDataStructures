import SwiftUI

struct AboutView: View {
    var body: some View {
        ZStack {
            // Confetti background (matches original)
            ConfettiBackground()
                .ignoresSafeArea()

            // Semi-transparent overlay for readability
            Color(nsColor: .windowBackgroundColor)
                .opacity(0.85)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 18) {
                    // Welcome title (matches original: bold 32pt)
                    Text("Welcome to the Algorithms & Data Structures!")
                        .font(.system(size: 32, weight: .bold))

                    // Description text (matches original AboutView content)
                    Text("""
                    Here you'll find implementations of popular algorithms and data structures in everyone's favorite new language Swift, with detailed explanations of how they work.

                    If you're a computer science student who needs to learn this stuff for exams -- or if you're a self-taught programmer who wants to brush up on the theory behind your craft -- you've come to the right place!

                    The goal of this project is to explain how algorithms work. The focus is on clarity and readability of the code, not on making a reusable library that you can drop into your own projects. That said, most of the code should be ready for production use but you may need to tweak it to fit into your own codebase.

                    Code is compatible with Xcode 9 and Swift 4. We'll keep this updated with the latest version of Swift.

                    Suggestions and contributions are welcome!
                    """)

                    Spacer()
                        .frame(height: 12)

                    // Donate / credit button with confetti (matches original ConfettiButton)
                    ConfettiButtonView(title: "Who wrote this \u{1F525} app? \u{1F914}") {
                        if let url = URL(string: "https://github.com/raywenderlich/swift-algorithm-club") {
                            NSWorkspace.shared.open(url)
                        }
                    }
                    .frame(maxWidth: 400)
                }
                .padding(.horizontal, 18)
                .padding(.top, 36)
                .padding(.bottom, 18)
            }
        }
        .navigationTitle("About")
    }
}
