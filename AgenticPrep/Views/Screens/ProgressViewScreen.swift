import SwiftUI

struct ProgressViewScreen: View {
    @EnvironmentObject private var viewModel: AppViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    SectionShell(
                        title: "Outcomes",
                        subtitle: "The loop closes with progress tracking, continuous learning, and better prep habits."
                    ) {
                        VStack(spacing: 14) {
                            ForEach(viewModel.progressStats) { stat in
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(stat.label)
                                            .font(.subheadline.weight(.semibold))
                                        Text(stat.footnote)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                    Text(stat.value)
                                        .font(.title2.weight(.black))
                                        .foregroundStyle(stat.color)
                                }
                                .padding(16)
                                .background(stat.color.opacity(0.10), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                            }
                        }
                    }

                    SectionShell(
                        title: "Confidence curve",
                        subtitle: "An in-app version of the trajectory shown in the assignment deck."
                    ) {
                        ConfidenceChart(points: viewModel.confidenceTrend)
                    }
                }
                .padding(20)
            }
            .background(Color(red: 1.0, green: 0.98, blue: 0.94).ignoresSafeArea())
            .navigationTitle("Progress")
        }
    }
}
