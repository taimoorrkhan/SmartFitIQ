import SwiftUI

/// Onboarding step 2: the terms must be scrolled to the end before they can be accepted.
struct PPETermsView: View {
    let onContinue: () -> Void

    /// Furthest point reached, 0 to 1. Never decreases, so scrolling back up doesn't lock the checkbox.
    @State private var readProgress = 0.0
    @State private var hasAgreed = false

    private var hasReachedEnd: Bool { readProgress > 0.99 }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Badge(text: "STEP 2 OF 6")
                ScreenTitle(text: "PPE terms")
                Text("Read through the workplace PPE scan agreement and biometric data policy to ensure safe, custom-fit protection.")
                    .font(.subheadline)
                    .foregroundStyle(Color("Theme/textSecondary"))

                termsDocument
                if !hasReachedEnd { scrollHint }
                agreement
                PrimaryButton(title: "Continue", icon: "arrow.right", action: onContinue)
                    .disabled(!hasAgreed)
            }
            .padding(16)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
        .background(Color("Theme/background"))
        .navigationTitle("PPE Terms")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var termsDocument: some View {
        VStack(spacing: 0) {
            ProgressView(value: readProgress)
                .accessibilityHidden(true)
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    ForEach(PPETermsSection.all, id: \.title) { section in
                        VStack(alignment: .leading, spacing: 4) {
                            HStack(spacing: 6) {
                                Symbol(name: section.icon, font: .callout, color: .accentColor)
                                Text(section.title)
                                    .font(.headline)
                                    .foregroundStyle(Color("Theme/textPrimary"))
                                    .accessibilityAddTraits(.isHeader)
                            }
                            Text(section.text)
                                .font(.subheadline)
                                .lineSpacing(4)
                                .foregroundStyle(Color("Theme/textSecondary"))
                        }
                    }
                    Label("End of document reached. You may now acknowledge below.", systemImage: "checkmark.circle")
                        .font(.footnote.weight(.medium))
                        .foregroundStyle(Color("Theme/textPrimary"))
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color("Theme/surface"), in: .rect(cornerRadius: 12))
                }
                .padding(16)
            }
            .frame(height: 290)
            .accessibilityIdentifier("ppeTermsDocument")
            .onScrollGeometryChange(for: Double.self) { geometry in
                guard geometry.contentSize.height > 0 else { return 0 }
                let scrollable = geometry.contentSize.height - geometry.containerSize.height
                return scrollable > 0 ? min(max(geometry.contentOffset.y / scrollable, 0), 1) : 1
            } action: { _, progress in
                readProgress = max(readProgress, progress)
            }
        }
        .background(.white)
        .clipShape(.rect(cornerRadius: 16))
        .shadow(color: .black.opacity(0.1), radius: 3, y: 2)
    }

    private var scrollHint: some View {
        HStack(spacing: 6) {
            Symbol(name: "arrow.down", font: .footnote, color: .accentColor)
            Text("Scroll to the end to continue")
                .font(.footnote.weight(.medium))
                .foregroundStyle(Color("Theme/textSecondary"))
        }
        .padding(.vertical, 4)
        .frame(maxWidth: .infinity)
        .background(Color("Theme/chip"), in: .capsule)
    }

    private var agreement: some View {
        Button { hasAgreed.toggle() } label: {
            HStack(spacing: 12) {
                Symbol(name: hasAgreed ? "checkmark.square.fill" : "square", font: .title2, color: .accentColor)
                Text("I have read and agree to the PPE terms")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Color("Theme/textPrimary"))
                    .multilineTextAlignment(.leading)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white, in: .rect(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .disabled(!hasReachedEnd)
        .opacity(hasReachedEnd ? 1 : 0.5)
        .accessibilityAddTraits(hasAgreed ? .isSelected : [])
    }
}

#Preview {
    NavigationStack {
        PPETermsView(onContinue: {})
    }
}
