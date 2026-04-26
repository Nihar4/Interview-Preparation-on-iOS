import SwiftUI

@main
struct AgenticPrepApp: App {
    @StateObject private var viewModel = AppViewModel(service: MockAgentService())

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(viewModel)
        }
    }
}
