import SwiftUI

struct ConfidenceChart: View {
    let points: [ConfidencePoint]

    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height
            let maxScore = max(points.map(\.score).max() ?? 100, 1)

            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Color(red: 0.98, green: 0.97, blue: 0.93))

                Path { path in
                    for (index, point) in points.enumerated() {
                        let x = width * CGFloat(index) / CGFloat(max(points.count - 1, 1))
                        let y = height - (CGFloat(point.score) / CGFloat(maxScore)) * (height - 28) - 12
                        if index == 0 {
                            path.move(to: CGPoint(x: x, y: y))
                        } else {
                            path.addLine(to: CGPoint(x: x, y: y))
                        }
                    }
                }
                .stroke(Color(red: 0.13, green: 0.46, blue: 0.90), style: StrokeStyle(lineWidth: 4, lineCap: .round, lineJoin: .round))

                ForEach(Array(points.enumerated()), id: \.element.id) { index, point in
                    let x = width * CGFloat(index) / CGFloat(max(points.count - 1, 1))
                    let y = height - (CGFloat(point.score) / CGFloat(maxScore)) * (height - 28) - 12

                    VStack(spacing: 6) {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 14, height: 14)
                            .overlay(
                                Circle()
                                    .stroke(Color(red: 0.13, green: 0.46, blue: 0.90), lineWidth: 4)
                            )
                        Text(point.week)
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(.secondary)
                    }
                    .position(x: x, y: y + 18)
                }
            }
        }
        .frame(height: 180)
    }
}
