import SwiftUI

/// Start a new participant, find an existing one, and see who is due for a re-scan.
struct OperatorHomeView: View {
    let organisation: String
    let onNewParticipant: () -> Void
    let onFindParticipant: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(organisation)
                    .font(.subheadline)
                    .foregroundStyle(Color("Theme/textSecondary"))

                PrimaryButton(title: "New participant", icon: "person.badge.plus", action: onNewParticipant)
                Button(action: onFindParticipant) {
                    Label("Find participant", systemImage: "magnifyingglass")
                        .fontWeight(.medium)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .buttonBorderShape(.roundedRectangle(radius: 12))
                .controlSize(.large)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Re-scans due")
                        .font(.headline)
                        .foregroundStyle(Color("Theme/textPrimary"))
                        .accessibilityAddTraits(.isHeader)
                    Text("No re-scans due today.")
                        .font(.subheadline)
                        .foregroundStyle(Color("Theme/textSecondary"))
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white, in: .rect(cornerRadius: 12))
                .shadow(color: .black.opacity(0.05), radius: 1, y: 1)
            }
            .padding(16)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
        .background(Color("Theme/background"))
        .navigationTitle("Today")
    }
}

#Preview {
    NavigationStack {
        OperatorHomeView(organisation: "Northfield Utilities", onNewParticipant: {}, onFindParticipant: {})
    }
}
