import SwiftUI

/// Launch screen shown while the saved session is checked.
struct SplashView: View {
    var body: some View {
        ZStack {
            Color("Theme/hero").ignoresSafeArea()
            rings
            VStack(spacing: 16) {
                ProgressView()
                    .controlSize(.large)
                    .tint(Color("Theme/mint"))
                Text("Checking your session…")
                    .font(.headline)
                    .foregroundStyle(.white)
            }
        }
        .overlay(alignment: .top) { wordmark.padding(.top, 64) }
    }

    private var wordmark: some View {
        HStack(spacing: 4) {
            Text("SmartFit\(Text("IQ").foregroundStyle(Color("Theme/heroLabel")))")
                .font(.title.bold())
                .tracking(-0.7)
                .foregroundStyle(.white)
            Circle()
                .fill(Color("Theme/heroLabel"))
                .frame(width: 6, height: 6)
        }
    }

    private var rings: some View {
        ZStack {
            Circle()
                .fill(Color("Theme/heroLabel").opacity(0.12))
                .frame(width: 380, height: 380)
                .blur(radius: 80)
            ForEach([238.0, 360.0], id: \.self) { diameter in
                Circle()
                    .stroke(Color("Theme/heroLabel").opacity(0.12), style: StrokeStyle(lineWidth: 1, dash: [4, 6]))
                    .frame(width: diameter, height: diameter)
            }
        }
        .accessibilityHidden(true)
    }
}

#Preview {
    SplashView()
}
