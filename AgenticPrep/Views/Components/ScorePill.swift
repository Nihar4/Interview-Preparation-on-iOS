import SwiftUI

struct ScorePill: View {
    let score: Int

    private var fillColor: Color {
        switch score {
        case 4...5:
            return Color(red: 0.20, green: 0.66, blue: 0.34)
        case 3:
            return Color(red: 0.95, green: 0.67, blue: 0.18)
        default:
            return Color(red: 0.87, green: 0.29, blue: 0.23)
        }
    }

    var body: some View {
        Text("\(score)/5")
            .font(.subheadline.weight(.bold))
            .foregroundStyle(fillColor)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(fillColor.opacity(0.14), in: Capsule())
    }
}
