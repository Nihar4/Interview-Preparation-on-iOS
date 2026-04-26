import SwiftUI

struct AgentBadge: View {
    let role: AgentRole

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: role.symbol)
            Text(role.rawValue)
                .font(.subheadline.weight(.semibold))
        }
        .foregroundStyle(role.tint)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(role.tint.opacity(0.12), in: Capsule())
    }
}
