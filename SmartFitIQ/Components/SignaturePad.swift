import SwiftUI

/// Finger-drawn signature. Each stroke is a list of points in the pad's coordinates.
struct SignaturePad: View {
    @Binding var strokes: [[CGPoint]]

    var body: some View {
        ZStack {
            if strokes.isEmpty {
                VStack(spacing: 6) {
                    Symbol(name: "signature", font: .title2, color: Color("Theme/textTertiary"))
                    Text("Sign here")
                        .font(.subheadline)
                        .foregroundStyle(Color("Theme/textTertiary"))
                }
            }
            Path { path in
                for stroke in strokes { path.addLines(stroke) }
            }
            .stroke(Color("Theme/textPrimary"), style: StrokeStyle(lineWidth: 2.5, lineCap: .round, lineJoin: .round))
        }
        .frame(maxWidth: .infinity)
        .frame(height: 176)
        .background(.white)
        .contentShape(.rect)
        // High priority, so signing doesn't scroll the screen.
        .highPriorityGesture(drawing)
        .accessibilityElement()
        .accessibilityLabel("Signature")
        .accessibilityValue(strokes.isEmpty ? "Empty" : "Signed")
        .accessibilityIdentifier("signaturePad")
        .accessibilityDirectTouch()
        .overlay(alignment: .topTrailing) {
            Button("Clear") { strokes = [] }
                .font(.footnote.weight(.medium))
                .buttonStyle(.bordered)
                .disabled(strokes.isEmpty)
                .padding(10)
        }
        .clipShape(.rect(cornerRadius: 12))
        .shadow(color: Color("Theme/hero").opacity(0.06), radius: 6, y: 6)
    }

    private var drawing: some Gesture {
        DragGesture(minimumDistance: 0)
            .onChanged { value in
                if strokes.isEmpty || value.location == value.startLocation {
                    strokes.append([value.location])
                } else {
                    strokes[strokes.count - 1].append(value.location)
                }
            }
    }
}
