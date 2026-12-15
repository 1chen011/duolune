
import SwiftUI

struct AppRootView: View {
    @State private var currentScreen: AuthScreen = .welcome

    private enum AuthScreen {
        case welcome
        case login
        case signUp
    }

    var body: some View {
        ZStack {
            switch currentScreen {
            case .welcome:
                WelcomeView(
                    onEmailContinue: {
                        navigate(to: .login)
                    }
                )

            case .login:
                LoginView(
                    onBack: {
                        navigate(to: .welcome)
                    },
                    onSignUp: {
                        navigate(to: .signUp)
                    }
                )

            case .signUp:
                SignUpView(
                    onBack: {
                        navigate(to: .login)
                    }
                )
            }
        }
        .animation(
            .easeInOut(duration: 0.25),
            value: currentScreen
        )
    }

    private func navigate(to screen: AuthScreen) {
        currentScreen = screen
    }
}

#Preview {
    AppRootView()
}
