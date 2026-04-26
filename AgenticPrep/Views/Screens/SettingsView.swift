import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var viewModel: AppViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    SectionShell(
                        title: "LLM configuration",
                        subtitle: "Paste your NVIDIA API key locally on this device. It is not stored in the repository."
                    ) {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Current mode: \(viewModel.serviceMode.rawValue)")
                                .font(.subheadline.weight(.semibold))

                            VStack(alignment: .leading, spacing: 8) {
                                Text("API Key")
                                    .font(.caption.weight(.bold))
                                SecureField("nvapi-...", text: $viewModel.configuration.apiKey)
                                    .textContentType(.password)
                                    .padding(14)
                                    .background(Color.black.opacity(0.04), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                            }

                            VStack(alignment: .leading, spacing: 8) {
                                Text("Base URL")
                                    .font(.caption.weight(.bold))
                                TextField("https://integrate.api.nvidia.com/v1", text: $viewModel.configuration.baseURL)
                                    .autocorrectionDisabled(true)
                                    .padding(14)
                                    .background(Color.black.opacity(0.04), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                            }

                            VStack(alignment: .leading, spacing: 8) {
                                Text("Model")
                                    .font(.caption.weight(.bold))
                                TextField("moonshotai/kimi-k2-instruct-0905", text: $viewModel.configuration.model)
                                    .autocorrectionDisabled(true)
                                    .padding(14)
                                    .background(Color.black.opacity(0.04), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                            }

                            HStack {
                                Button("Save & Connect") {
                                    Task {
                                        await viewModel.saveConfiguration()
                                    }
                                }
                                .buttonStyle(.borderedProminent)

                                Button("Use Demo Mode") {
                                    viewModel.clearConfiguration()
                                }
                                .buttonStyle(.bordered)
                            }
                        }
                    }

                    SectionShell(
                        title: "Submission note",
                        subtitle: "This app keeps credentials out of Git and lets you demonstrate a real LLM during grading."
                    ) {
                        Text("For submission, keep the repo clean and enter the API key only on your local machine before running the app in Xcode.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(20)
            }
            .background(Color(red: 0.97, green: 0.97, blue: 1.0).ignoresSafeArea())
            .navigationTitle("Settings")
        }
    }
}
