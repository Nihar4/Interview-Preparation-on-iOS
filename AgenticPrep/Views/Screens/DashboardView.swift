import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var viewModel: AppViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    hero

                    if let errorMessage = viewModel.errorMessage, errorMessage.isEmpty == false {
                        Text(errorMessage)
                            .font(.footnote)
                            .foregroundStyle(.red)
                            .padding(14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.red.opacity(0.08), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }

                    SectionShell(
                        title: "Unified assistant",
                        subtitle: "Both agents feed one personal study loop that follows the assignment architecture."
                    ) {
                        VStack(alignment: .leading, spacing: 14) {
                            HStack {
                                Text(viewModel.serviceMode.rawValue)
                                    .font(.caption.weight(.bold))
                                    .foregroundStyle(viewModel.serviceMode == .live ? Color.green : Color.orange)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background((viewModel.serviceMode == .live ? Color.green : Color.orange).opacity(0.14), in: Capsule())
                                Spacer()
                                Button("Refresh") {
                                    Task {
                                        await viewModel.refreshLiveContent()
                                    }
                                }
                                .buttonStyle(.bordered)
                            }

                            Text(viewModel.assistantBrief.headline)
                                .font(.headline.weight(.semibold))

                            Text(viewModel.assistantBrief.message)
                                .foregroundStyle(.secondary)

                            ForEach(viewModel.assistantBrief.actions) { step in
                                HStack(alignment: .top, spacing: 12) {
                                    Circle()
                                        .fill(Color(red: 0.98, green: 0.61, blue: 0.19))
                                        .frame(width: 10, height: 10)
                                        .padding(.top, 7)

                                    VStack(alignment: .leading, spacing: 4) {
                                        HStack {
                                            Text(step.title)
                                                .font(.subheadline.weight(.semibold))
                                            Spacer()
                                            Text(step.duration)
                                                .font(.caption.weight(.bold))
                                                .foregroundStyle(.secondary)
                                        }

                                        Text(step.detail)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                        }
                    }

                    SectionShell(
                        title: "Agent feed",
                        subtitle: "Real-time prompts from interview prep, FAQ reinforcement, and the assistant layer."
                    ) {
                        VStack(spacing: 14) {
                            ForEach(viewModel.spotlightCards) { card in
                                VStack(alignment: .leading, spacing: 10) {
                                    AgentBadge(role: card.role)
                                    Text(card.title)
                                        .font(.headline.weight(.bold))
                                    Text(card.subtitle)
                                        .font(.subheadline.weight(.semibold))
                                    Text(card.detail)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(16)
                                .background(card.role.tint.opacity(0.09), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                            }
                        }
                    }

                    SectionShell(
                        title: "Conversation snapshot",
                        subtitle: "A preview of how the assistant keeps learning from your activity."
                    ) {
                        VStack(spacing: 12) {
                            ForEach(viewModel.chatMessages.prefix(3)) { message in
                                HStack {
                                    if message.isUser { Spacer() }

                                    VStack(alignment: .leading, spacing: 8) {
                                        Text(message.isUser ? "You" : message.role.rawValue)
                                            .font(.caption.weight(.bold))
                                            .foregroundStyle(message.isUser ? Color.blue : message.role.tint)
                                        Text(message.text)
                                            .font(.subheadline)
                                    }
                                    .padding(14)
                                    .background(
                                        (message.isUser ? Color.blue.opacity(0.10) : message.role.tint.opacity(0.12)),
                                        in: RoundedRectangle(cornerRadius: 18, style: .continuous)
                                    )

                                    if message.isUser == false { Spacer() }
                                }
                            }
                        }
                    }
                }
                .padding(20)
            }
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.95, green: 0.97, blue: 1.0),
                        Color(red: 1.0, green: 0.97, blue: 0.92)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Agentic Prep")
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("From FAQ assistant to interview coach, all in one iPhone app.")
                .font(.system(size: 32, weight: .bold, design: .rounded))

            Text("This project mirrors the course pitch deck: two specialized agents, one personal assistant platform, and native iOS delivery for on-demand practice.")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack(spacing: 10) {
                AgentBadge(role: .interviewPrep)
                AgentBadge(role: .technicalFAQ)
            }

            Text("Mode: \(viewModel.serviceMode.rawValue)")
                .font(.caption.weight(.bold))
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color.white.opacity(0.14), in: Capsule())
        }
        .padding(24)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.10, green: 0.14, blue: 0.22),
                    Color(red: 0.14, green: 0.32, blue: 0.48)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 30, style: .continuous)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .stroke(Color.white.opacity(0.18), lineWidth: 1)
        )
        .foregroundStyle(.white)
    }
}
