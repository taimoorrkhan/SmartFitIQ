import SwiftUI

/// Full-width main action. Shows progress and blocks repeat taps while `action` runs.
struct PrimaryButton: View {
    let title: LocalizedStringKey
    var icon: String?
    let action: () async -> Void

    @State private var isRunning = false

    var body: some View {
        Button {
            isRunning = true
            Task {
                await action()
                isRunning = false
            }
        } label: {
            HStack(spacing: 8) {
                Text(title).fontWeight(.medium)
                if isRunning {
                    ProgressView()
                } else if let icon {
                    Symbol(name: icon, font: .body, color: .white)
                }
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.roundedRectangle(radius: 12))
        .controlSize(.large)
        .disabled(isRunning)
    }
}
