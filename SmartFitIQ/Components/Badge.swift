import SwiftUI

/// Small capsule label, e.g. "STEP 1 OF 6". Mint, or grey when muted.
struct Badge: View {
    let text: LocalizedStringKey
    var hasDot = false
    var isMuted = false

    var body: some View {
        HStack(spacing: 6) {
            if hasDot { Circle().frame(width: 6, height: 6) }
            Text(text)
                .font(.caption2.bold())
                .tracking(0.55)
        }
        .foregroundStyle(Color(isMuted ? "Theme/textSecondary" : "Theme/onMintSoft"))
        .padding(.horizontal, 12)
        .padding(.vertical, 4)
        .background(isMuted ? Color("Theme/chip") : Color("Theme/mint").opacity(0.6), in: .capsule)
    }
}
