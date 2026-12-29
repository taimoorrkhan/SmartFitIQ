import SwiftUI

/// Logo tile and app name.
struct BrandMark: View {
    var iconColor = Color("Theme/mint")
    var tileColor = Color("Theme/hero")

    var body: some View {
        HStack(spacing: 10) {
            Symbol(name: "dot.viewfinder", font: .title3, color: iconColor)
                .frame(width: 40, height: 40)
                .background(tileColor, in: .rect(cornerRadius: 12))
            Text("SmartFitIQ")
                .font(.headline)
                .foregroundStyle(Color("Theme/hero"))
        }
    }
}
