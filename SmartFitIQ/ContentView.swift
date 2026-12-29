//
//  ContentView.swift
//  SmartFitIQ
//
//  Created by Taimoor Khan on 14/11/2026.
//

import SwiftUI

struct ContentView: View {
    private enum Phase {
        case checkingSession, signedOut, welcome(User), onboarding
    }

    private let auth = AuthService()
    @State private var phase = Phase.checkingSession

    private var isOnboarding: Bool {
        if case .onboarding = phase { true } else { false }
    }

    var body: some View {
        Group {
            switch phase {
            case .checkingSession:
                SplashView()
                    .task {
                        if let user = await auth.currentUser() {
                            phase = .welcome(user)
                        } else {
                            phase = .signedOut
                        }
                    }
            case .signedOut:
                AuthFlowView(auth: auth) { phase = .welcome($0) }
            case .welcome(let user):
                WelcomeView(user: user)
                    .task {
                        try? await Task.sleep(for: .seconds(2))
                        phase = .onboarding
                    }
            case .onboarding:
                OnboardingFlowView()
            }
        }
        // The design has one look: green screens need a white status bar, light screens a dark one.
        .preferredColorScheme(isOnboarding ? .light : .dark)
    }
}

#Preview {
    ContentView()
}
