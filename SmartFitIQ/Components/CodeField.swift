import SwiftUI

/// One-time-code entry: a single text field drawn as separate digit boxes,
/// so autofill, paste and VoiceOver work as they do for any field.
struct CodeField: View {
    @Binding var code: String

    @FocusState private var isFocused: Bool

    var body: some View {
        let digits = Array(code)

        HStack(spacing: 10) {
            ForEach(0..<OneTimeCode.length, id: \.self) { index in
                Text(index < digits.count ? String(digits[index]) : " ")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(Color("Theme/textPrimary"))
                    .frame(maxWidth: .infinity, minHeight: 56)
                    .background(.white, in: .rect(cornerRadius: 8))
                    .overlay {
                        if isFocused && index == min(digits.count, OneTimeCode.length - 1) {
                            RoundedRectangle(cornerRadius: 8).stroke(Color.accentColor, lineWidth: 2)
                        }
                    }
                    .shadow(color: .black.opacity(0.05), radius: 1, y: 1)
            }
        }
        .accessibilityHidden(true)
        .overlay {
            TextField("", text: $code)
                .keyboardType(.numberPad)
                .textContentType(.oneTimeCode)
                .foregroundStyle(.clear)
                .tint(.clear)
                .focused($isFocused)
                .accessibilityLabel("6-digit code")
        }
        .contentShape(.rect)
        .onTapGesture { isFocused = true }
        .onAppear { isFocused = true }
        .onChange(of: code) { code = OneTimeCode.sanitize(code) }
    }
}
