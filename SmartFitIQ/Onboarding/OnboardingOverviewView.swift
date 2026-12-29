import SwiftUI

/// Introduces the three stages of the fitting process.
struct OnboardingOverviewView: View {
    let onStart: () -> Void
    let onHandBack: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                BrandMark(iconColor: .accentColor, tileColor: Color("Theme/heroLabel"))

                VStack(alignment: .leading, spacing: 8) {
                    ScreenTitle(text: "Welcome to SmartFitIQ", color: Color("Theme/hero"))
                    Text("We’ll take one quick 3D scan to find the right size of PPE for you.")
                        .foregroundStyle(Color("Theme/textSecondary"))
                }

                VStack(spacing: 12) {
                    StageCard(icon: "checklist", badge: "STEP 1", title: "Your details and consent", detail: "about 3 minutes")
                    StageCard(icon: "figure.arms.open", badge: "STEP 2", title: "One full-body scan", detail: "stand still for about 2 minutes")
                    StageCard(icon: "checkmark.shield", badge: "STEP 3", title: "Your PPE sizes", detail: "we’ll check the fit with you")
                }

                VStack(spacing: 4) {
                    PrimaryButton(title: "Get started", action: onStart)
                    Button("Hand back to operator", action: onHandBack)
                        .font(.subheadline.weight(.medium))
                        .frame(minHeight: 44)
                }
            }
            .padding(16)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
        .background(Color("Theme/background"))
        .toolbarVisibility(.hidden, for: .navigationBar)
    }
}

private struct StageCard: View {
    let icon: String
    let badge: LocalizedStringKey
    let title: LocalizedStringKey
    let detail: LocalizedStringKey

    var body: some View {
        HStack(spacing: 16) {
            Symbol(name: icon, font: .title3, color: .accentColor)
                .frame(width: 48, height: 48)
                .background(Color("Theme/heroLabel"), in: .rect(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 4) {
                Badge(text: badge)
                Text(title)
                    .font(.headline)
                    .foregroundStyle(Color("Theme/textPrimary"))
                Text(detail)
                    .font(.subheadline)
                    .foregroundStyle(Color("Theme/textSecondary"))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(16)
        .background(.white, in: .rect(cornerRadius: 12))
        .shadow(color: .black.opacity(0.1), radius: 3, y: 2)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    OnboardingOverviewView(onStart: {}, onHandBack: {})
}
