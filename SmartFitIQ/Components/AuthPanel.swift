import SwiftUI

/// The light panel on a green backdrop shared by the sign-in screens.
struct AuthPanel<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) { content }
                .padding(.horizontal, 20)
                .padding(.top, 24)
                .padding(.bottom, 32)
                .frame(maxWidth: 448)
                .frame(maxWidth: .infinity)
                .background(
                    Color("Theme/background"),
                    in: UnevenRoundedRectangle(topLeadingRadius: 28, topTrailingRadius: 28)
                )
        }
        .background(Color("Theme/hero"))
        // The app is in dark mode here for a white status bar; the panel itself is light.
        .environment(\.colorScheme, .light)
    }
}
