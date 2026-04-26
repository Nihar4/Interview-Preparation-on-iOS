import SwiftUI

struct FAQView: View {
    @EnvironmentObject private var viewModel: AppViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    SectionShell(
                        title: "Technical FAQ agent",
                        subtitle: "Structured knowledge, FAQ generation, and concept reinforcement."
                    ) {
                        VStack(spacing: 14) {
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundStyle(.secondary)
                                TextField("Search concepts, iOS topics, or interview ideas", text: $viewModel.faqQuery)
                                    .autocorrectionDisabled(true)
                                    .onChange(of: viewModel.faqQuery) { _, _ in
                                        viewModel.searchFAQ()
                                    }
                            }
                            .padding(14)
                            .background(Color.black.opacity(0.04), in: RoundedRectangle(cornerRadius: 18, style: .continuous))

                            HStack {
                                Button("Ask FAQ") {
                                    Task {
                                        await viewModel.askFAQ()
                                    }
                                }
                                .buttonStyle(.borderedProminent)
                                .disabled(viewModel.isWorking || viewModel.faqQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

                                Text(viewModel.serviceMode.rawValue)
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(.secondary)
                            }

                            if viewModel.isWorking {
                                ProgressView("Generating answer...")
                            }

                            if let liveAnswer = viewModel.faqAnswer {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text(liveAnswer.topic.uppercased())
                                        .font(.caption.weight(.bold))
                                        .foregroundStyle(Color(red: 0.11, green: 0.68, blue: 0.56))
                                    Text(liveAnswer.question)
                                        .font(.headline.weight(.semibold))
                                    Text(liveAnswer.answer)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                    Text("Reinforcement: \(liveAnswer.reinforcementPrompt)")
                                        .font(.caption)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(16)
                                .background(Color(red: 0.08, green: 0.25, blue: 0.20).opacity(0.06), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                            }

                            ForEach(viewModel.faqItems) { item in
                                VStack(alignment: .leading, spacing: 10) {
                                    HStack {
                                        Text(item.topic.uppercased())
                                            .font(.caption.weight(.bold))
                                            .foregroundStyle(Color(red: 0.11, green: 0.68, blue: 0.56))
                                        Spacer()
                                        Image(systemName: "brain.head.profile")
                                            .foregroundStyle(Color(red: 0.11, green: 0.68, blue: 0.56))
                                    }

                                    Text(item.question)
                                        .font(.headline.weight(.semibold))
                                    Text(item.answer)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)

                                    Text("Reinforcement: \(item.reinforcementPrompt)")
                                        .font(.caption)
                                        .foregroundStyle(.primary)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(16)
                                .background(Color(red: 0.11, green: 0.68, blue: 0.56).opacity(0.08), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                            }
                        }
                    }
                }
                .padding(20)
            }
            .background(Color(red: 0.94, green: 1.0, blue: 0.98).ignoresSafeArea())
            .navigationTitle("FAQ Coach")
        }
    }
}
