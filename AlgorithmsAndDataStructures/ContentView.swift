import SwiftUI

struct ContentView: View {
    @AppStorage("has_seen_onboarding") private var hasSeenOnboarding = false
    @State private var showOnboarding = false

    var body: some View {
        TabView {
            AlgorithmsTabView()
                .tabItem {
                    Label("Algorithms", systemImage: "function")
                }

            DataStructuresTabView()
                .tabItem {
                    Label("Data Structures", systemImage: "square.stack.3d.up.fill")
                }

            PuzzlesTabView()
                .tabItem {
                    Label("Puzzles", systemImage: "puzzlepiece.fill")
                }

            AboutView()
                .tabItem {
                    Label("About", systemImage: "info.circle.fill")
                }
        }
        .sheet(isPresented: $showOnboarding) {
            OnboardingView {
                hasSeenOnboarding = true
                showOnboarding = false
            }
        }
        .onAppear {
            if !hasSeenOnboarding {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    showOnboarding = true
                }
            }
        }
    }
}
