import SwiftUI

/// Brief greeting shown after sign-in while the next screen is prepared.
struct WelcomeView: View {
    let user: User

    var body: some View {
        VStack(spacing: 16) {
            organisation
            avatar
            Text("Welcome, \(user.firstName)")
                .font(.title2.bold())
                .accessibilityAddTraits(.isHeader)
            ProgressView()
                .controlSize(.large)
                .tint(.accentColor)
            Text("Opening your home screen…").font(.headline)
        }
        .multilineTextAlignment(.center)
        .foregroundStyle(Color("Theme/textPrimary"))
        .padding(24)
        .frame(maxWidth: 448)
        .background(.white, in: .rect(cornerRadius: 20))
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background { backdrop }
        .environment(\.colorScheme, .light)
    }

    private var organisation: some View {
        HStack(spacing: 8) {
            Symbol(name: "building.2", font: .footnote, color: .accentColor)
            Text(user.organisation).font(.footnote.weight(.semibold))
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(Color("Theme/mint").opacity(0.35), in: .capsule)
    }

    private var avatar: some View {
        Symbol(name: "person.fill", font: .title, color: Color("Theme/hero"))
            .frame(width: 64, height: 64)
            .background(Color("Theme/surface"), in: .circle)
            .padding(8)
            .background(Color("Theme/mint").opacity(0.3), in: .circle)
            .overlay(alignment: .bottomTrailing) {
                Symbol(name: "shield", font: .caption, color: .white)
                    .frame(width: 24, height: 24)
                    .background(Color.accentColor, in: .circle)
            }
    }

    private var backdrop: some View {
        Color("Theme/hero")
            .overlay(alignment: .topTrailing) { glow.offset(x: 40, y: -40) }
            .overlay(alignment: .bottomLeading) { glow.offset(x: -40, y: 48) }
            .clipped()
            .ignoresSafeArea()
    }

    private var glow: some View {
        Circle()
            .fill(Color("Theme/heroLabel").opacity(0.15))
            .frame(width: 300, height: 300)
            .blur(radius: 64)
    }
}

#Preview {
    WelcomeView(user: User(firstName: "Alex", organisation: "Northfield Utilities", role: .employee))
}
