import SwiftUI

/// Small mint capsule label, e.g. "STEP 1 OF 6".
struct Badge: View {
    let text: LocalizedStringKey
    var hasDot = false

    var body: some View {
        HStack(spacing: 6) {
            if hasDot { Circle().frame(width: 6, height: 6) }
            Text(text)
                .font(.caption2.bold())
                .tracking(0.55)
        }
        .foregroundStyle(Color("Theme/onMintSoft"))
        .padding(.horizontal, 12)
        .padding(.vertical, 4)
        .background(Color("Theme/mint").opacity(0.6), in: .capsule)
    }
}
