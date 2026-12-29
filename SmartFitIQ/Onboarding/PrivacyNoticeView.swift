import SwiftUI

/// Explains what the body scan captures, keeps and shares.
/// Without `onContinue` it is read-only: no step badge or Continue button.
struct PrivacyNoticeView: View {
    var onContinue: (() -> Void)?

    @State private var isFullNoticeExpanded = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                header
                ScanHeroCard()
                summaryCards
                fullNotice
            }
            .padding(16)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
        .background(Color("Theme/background"))
        .safeAreaInset(edge: .bottom, spacing: 0) {
            if let onContinue {
                BottomBar {
                    PrimaryButton(title: "Continue", icon: "arrow.right", action: onContinue)
                }
            }
        }
        .navigationTitle("Privacy Notice")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            if onContinue != nil {
                Badge(text: "STEP 3 OF 6", hasDot: true).padding(.bottom, 12)
            }
            ScreenTitle(text: "How we use your data")
            Text("Clear, transparent terms regarding your biometric scan and PPE fitting data.")
                .font(.subheadline)
                .foregroundStyle(Color("Theme/textSecondary"))
        }
    }

    private var summaryCards: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("AT A GLANCE")
                .font(.footnote.weight(.semibold))
                .tracking(0.65)
                .foregroundStyle(Color("Theme/textTertiary"))
                .padding(.horizontal, 4)
                .accessibilityAddTraits(.isHeader)

            SummaryCard(
                icon: "dot.radiowaves.left.and.right",
                title: "What we capture",
                detail: "One 3D scan of your body, including comprehensive volumetric maps of your face and feet."
            ) {
                Symbol(name: "checkmark.circle", font: .callout, color: Color("Theme/textTertiary"))
            }
            SummaryCard(
                icon: "ruler",
                title: "What we keep",
                detail: "Only numerical metric measurements and PPE equipment profile sizes (gloves, respirators, boots)."
            ) {
                Symbol(name: "checkmark.circle", font: .callout, color: Color("Theme/textTertiary"))
            }
            SummaryCard(
                icon: "trash",
                title: "The 3D scan file",
                detail: "Immediately deleted after anthropometric extraction, unless you explicitly choose to retain it in your vault."
            ) {
                Text("Auto-Purged")
                    .font(.caption2)
                    .foregroundStyle(Color("Theme/textPrimary"))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(Color("Theme/chip"), in: .capsule)
            }
            SummaryCard(
                icon: "person.text.rectangle",
                title: "Who sees it",
                detail: "Only your assigned employer's PPE safety fulfillment team. Never shared, monetized, or marketed."
            ) {
                HStack(spacing: 4) {
                    Symbol(name: "lock", font: .caption, color: .accentColor)
                    Text("Never Sold")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                }
            }
            SummaryCard(
                icon: "person.badge.shield.checkmark",
                title: "Your rights",
                detail: "Inspect, export, rectify, or erase your biometric sizing profile at any time with instantaneous revocation."
            ) {
                Symbol(name: "checkmark.shield", font: .callout, color: Color("Theme/textTertiary"))
            }
        }
    }

    private var fullNotice: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation { isFullNoticeExpanded.toggle() }
            } label: {
                HStack(spacing: 8) {
                    Symbol(name: "lock.shield", font: .body, color: .accentColor)
                    Text("Read the full privacy notice")
                        .font(.body.weight(.medium))
                        .foregroundStyle(Color("Theme/textPrimary"))
                        .multilineTextAlignment(.leading)
                    Spacer()
                    Symbol(name: "chevron.down", font: .footnote, color: Color("Theme/textTertiary"))
                        .rotationEffect(.degrees(isFullNoticeExpanded ? 180 : 0))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 13)
                .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .accessibilityValue(isFullNoticeExpanded ? "Expanded" : "Collapsed")

            if isFullNoticeExpanded {
                // TODO: replace with the approved legal text before release.
                Text("Full privacy notice text to be supplied.")
                    .font(.subheadline)
                    .foregroundStyle(Color("Theme/textSecondary"))
                    .padding([.horizontal, .bottom], 16)
            }
        }
        .background(Color("Theme/surface"))
        .clipShape(.rect(cornerRadius: 12))
    }
}

private struct ScanHeroCard: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack(alignment: .top, spacing: 16) {
                Symbol(name: "figure.arms.open", font: .title3, color: Color("Theme/onMintSoft"))
                    .frame(width: 44, height: 44)
                    .background(Color("Theme/mint"), in: .circle)

                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text("One Single Full-Body Scan")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .accessibilityAddTraits(.isHeader)
                        Text("ZERO\nREDO")
                            .font(.caption2.bold())
                            .foregroundStyle(Color("Theme/onMint"))
                            .padding(.leading, 8)
                            .padding(.trailing, 24)
                            .padding(.vertical, 2)
                            .background(Color("Theme/mint"), in: .capsule)
                            .fixedSize()
                    }
                    Text("Body, face & feet: all precise measurements come from \(Text("ONE single capture").fontWeight(.semibold).foregroundStyle(.white)). No uncomfortable repeat sessions required.")
                        .font(.subheadline)
                        .lineSpacing(4)
                        .foregroundStyle(Color("Theme/heroBody"))
                }
            }

            HStack(spacing: 8) {
                Symbol(name: "cube.transparent", font: .callout, color: Color("Theme/mint"))
                Text("Point cloud density")
                    .font(.footnote)
                    .foregroundStyle(Color("Theme/heroLabel"))
                Spacer()
                Text("0.4mm precision")
                    .font(.caption2.bold().monospaced())
                    .foregroundStyle(.white)
            }
            .padding(10)
            .background(.black.opacity(0.2), in: .rect(cornerRadius: 8))
        }
        .padding(16)
        .background(alignment: .bottomTrailing) {
            Circle()
                .fill(Color.accentColor.opacity(0.3))
                .frame(width: 176, height: 176)
                .blur(radius: 40)
                .offset(x: 40, y: 40)
        }
        .background(Color("Theme/hero"))
        .clipShape(.rect(cornerRadius: 12))
        .shadow(color: .black.opacity(0.1), radius: 3, y: 4)
    }
}

private struct SummaryCard<Accessory: View>: View {
    let icon: String
    let title: LocalizedStringKey
    let detail: LocalizedStringKey
    @ViewBuilder let accessory: Accessory

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Symbol(name: icon, font: .body, color: .accentColor)
                .frame(width: 40, height: 40)
                .background(Color("Theme/surface"), in: .circle)

            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(Color("Theme/textPrimary"))
                    Spacer()
                    accessory
                }
                Text(detail)
                    .font(.subheadline)
                    .foregroundStyle(Color("Theme/textSecondary"))
            }
        }
        .padding(16)
        .background(.white, in: .rect(cornerRadius: 12))
        .shadow(color: Color("Theme/hero").opacity(0.06), radius: 8, y: 4)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    NavigationStack {
        PrivacyNoticeView(onContinue: {})
    }
}
