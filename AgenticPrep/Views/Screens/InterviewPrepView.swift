import SwiftUI

struct InterviewPrepView: View {
    @EnvironmentObject private var viewModel: AppViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    SectionShell(
                        title: "Interview preparation agent",
                        subtitle: "Simulated interview, live feedback, and compound improvement."
                    ) {
                        VStack(alignment: .leading, spacing: 14) {
                            AgentBadge(role: .interviewPrep)

                            if viewModel.isWorking {
                                ProgressView("Working with \(viewModel.serviceMode.rawValue.lowercased())...")
                            }

                            Text(viewModel.currentQuestion.category + " · " + viewModel.currentQuestion.difficulty)
                                .font(.caption.weight(.bold))
                                .foregroundStyle(.secondary)

                            Text(viewModel.currentQuestion.prompt)
                                .font(.headline.weight(.semibold))

                            Text("Follow-up: \(viewModel.currentQuestion.followUp)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            TextEditor(text: $viewModel.answerDraft)
                                .frame(minHeight: 180)
                                .padding(12)
                                .background(Color.black.opacity(0.04), in: RoundedRectangle(cornerRadius: 18, style: .continuous))

                            HStack {
                                Button("Evaluate Answer") {
                                    Task {
                                        await viewModel.submitAnswer()
                                    }
                                }
                                .buttonStyle(.borderedProminent)
                                .disabled(viewModel.isWorking)

                                Button("New Prompt") {
                                    Task {
                                        await viewModel.loadNextQuestion()
                                    }
                                }
                                .buttonStyle(.bordered)
                                .disabled(viewModel.isWorking)
                            }
                        }
                    }

                    if let feedback = viewModel.feedback {
                        SectionShell(
                            title: "Real-time feedback",
                            subtitle: "Rubric scoring on clarity, correctness, communication, and edge cases."
                        ) {
                            VStack(alignment: .leading, spacing: 16) {
                                Text(feedback.summary)
                                    .font(.subheadline)

                                ForEach(feedback.rubric) { item in
                                    HStack(alignment: .top) {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(item.metric)
                                                .font(.subheadline.weight(.semibold))
                                            Text(item.note)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        ScorePill(score: item.score)
                                    }
                                }

                                Divider()

                                Text("Strengths")
                                    .font(.headline.weight(.semibold))
                                ForEach(feedback.strengths, id: \.self) { line in
                                    Text("• \(line)")
                                        .font(.subheadline)
                                }

                                Text("Next improvements")
                                    .font(.headline.weight(.semibold))
                                ForEach(feedback.improvements, id: \.self) { line in
                                    Text("• \(line)")
                                        .font(.subheadline)
                                }

                                Text("Next drill: \(feedback.nextDrill)")
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(Color(red: 0.98, green: 0.61, blue: 0.19))
                            }
                        }
                    }
                }
                .padding(20)
            }
            .background(Color(red: 0.96, green: 0.98, blue: 1.0).ignoresSafeArea())
            .navigationTitle("Mock Interview")
        }
    }
}
