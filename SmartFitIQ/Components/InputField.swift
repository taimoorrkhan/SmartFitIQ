import SwiftUI

/// A text field with a visible label and optional leading icon.
struct InputField: View {
    let label: LocalizedStringKey
    let prompt: String
    var icon: String?
    var isRequired = false
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 4) {
                Text(label).foregroundStyle(Color("Theme/textPrimary"))
                if isRequired { Text("*").foregroundStyle(.red) }
            }
            .font(.headline)
            .accessibilityHidden(true)

            HStack(spacing: 10) {
                if let icon {
                    Symbol(name: icon, font: .body, color: Color("Theme/textSecondary"))
                        .frame(width: 24)
                }
                // Verbatim, because Text turns email addresses into links.
                TextField(label, text: $text, prompt: Text(verbatim: prompt))
                    // Set explicitly: with a prompt, the title alone is not exposed as the label.
                    .accessibilityLabel(label)
                    .accessibilityHint(isRequired ? "Required" : "")
            }
            .padding(14)
            .background(.white, in: .rect(cornerRadius: 12))
            .shadow(color: .black.opacity(0.05), radius: 1, y: 1)
        }
    }
}
