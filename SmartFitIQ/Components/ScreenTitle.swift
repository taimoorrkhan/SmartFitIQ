import SwiftUI

/// The large heading at the top of a screen's content.
struct ScreenTitle: View {
    let text: LocalizedStringKey
    var color = Color("Theme/textPrimary")

    var body: some View {
        Text(text)
            .font(.title.bold())
            .tracking(-0.7)
            .foregroundStyle(color)
            .accessibilityAddTraits(.isHeader)
    }
}
