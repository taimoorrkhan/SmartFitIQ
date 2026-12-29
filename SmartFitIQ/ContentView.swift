//
//  ContentView.swift
//  SmartFitIQ
//
//  Created by Taimoor Khan on 14/11/2026.
//

import SwiftUI

struct ContentView: View {
    private enum Phase {
        case checkingSession, signedOut, welcome(User), home(User)
    }

    private let auth = AuthService()
    @State private var phase = Phase.checkingSession

    private var isHome: Bool {
        if case .home = phase { true } else { false }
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
                        phase = .home(user)
                    }
            case .home(let user):
                switch user.role {
                case .operator: OperatorView(user: user, onSignOut: signOut)
                case .employee: EmployeeView(user: user, onSignOut: signOut)
                }
            }
        }
        // The design has one look: green screens need a white status bar, light screens a dark one.
        .preferredColorScheme(isHome ? .light : .dark)
    }

    // TODO: also clear the saved session once AuthService stores one.
    private func signOut() { phase = .signedOut }
}

#Preview {
    ContentView()
}
