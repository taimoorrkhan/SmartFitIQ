import SwiftUI

/// A decorative SF Symbol, hidden from VoiceOver.
struct Symbol: View {
    let name: String
    let font: Font
    let color: Color

    var body: some View {
        Image(systemName: name)
            .font(font)
            .foregroundStyle(color)
            .accessibilityHidden(true)
    }
}
