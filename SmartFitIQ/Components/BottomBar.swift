import SwiftUI

/// Translucent bar for a screen's main actions. Place it in a bottom `safeAreaInset`.
struct BottomBar<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(spacing: 4) { content }
            .frame(maxWidth: 448)
            .padding(16)
            .frame(maxWidth: .infinity)
            .background {
                Rectangle()
                    .fill(.bar)
                    .shadow(color: Color("Theme/hero").opacity(0.06), radius: 12, y: -8)
                    .ignoresSafeArea(edges: .bottom)
            }
    }
}
