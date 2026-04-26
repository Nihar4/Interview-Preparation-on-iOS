import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            InterviewPrepView()
                .tabItem {
                    Label("Interview", systemImage: "bubble.left.and.exclamationmark.bubble.right")
                }

            FAQView()
                .tabItem {
                    Label("FAQ", systemImage: "book")
                }

            ProgressViewScreen()
                .tabItem {
                    Label("Progress", systemImage: "chart.line.uptrend.xyaxis")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
    }
}
