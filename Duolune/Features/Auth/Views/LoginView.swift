
import SwiftUI

struct LoginView: View {
    let onBack: () -> Void
    let onSignUp: () -> Void

    @State private var email = ""
    @State private var password = ""
    @State private var emailError: String?
    @State private var passwordError: String?
    @State private var showForgotPassword = false
    @State private var showMockNotice = false

    private var canSubmit: Bool {
        !email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        && !password.isEmpty
    }

    var body: some View {
        ZStack {
            AppColors.background.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Button(action: onBack) {
                        Label("Back", systemImage: "chevron.left")
                            .font(AppTypography.body)
                    }
                    .tint(AppColors.periwinkle)

                    Spacer()

                    LunarLogoView(
                        size: 40,
                        illuminatedCount: 8
                    )
                }
                .padding(.horizontal, AppSpacing.lg)
                .padding(.top, AppSpacing.md)

                ScrollView {
                    VStack(alignment: .leading, spacing: AppSpacing.md) {
                        Text("Welcome back")
                            .font(.system(
                                .largeTitle,
                                design: .serif
                            ))
                            .foregroundStyle(AppColors.textPrimary)
                            .padding(.top, AppSpacing.xl)

                        Text("Pick up where your last night ended.")
                            .font(AppTypography.body)
                            .foregroundStyle(AppColors.textSecondary)
                            .padding(.bottom, AppSpacing.md)

                        DuoluneTextField(
                            title: "Email",
                            placeholder: "you@example.com",
                            text: $email,
                            errorMessage: emailError,
                            keyboardType: .emailAddress,
                            contentType: .emailAddress
                        )

                        DuoluneSecureField(
                            title: "Password",
                            text: $password,
                            errorMessage: passwordError,
                            contentType: .password
                        )

                        Button("Forgot password?") {
                            showForgotPassword = true
                        }
                        .font(AppTypography.callout)
                        .foregroundStyle(AppColors.periwinkle)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                    .padding(.horizontal, AppSpacing.lg)
                }
                .scrollDismissesKeyboard(.interactively)

                VStack(spacing: AppSpacing.md) {
                    DuoluneButton(
                        title: "Log in",
                        isDisabled: !canSubmit,
                        action: validateLogin
                    )

                    HStack(spacing: 4) {
                        Text("New to Duolune?")
                            .foregroundStyle(AppColors.textSecondary)

                        Button("Create an account", action: onSignUp)
                            .foregroundStyle(AppColors.periwinkle)
                    }
                    .font(AppTypography.footnote)
                }
                .padding(.horizontal, AppSpacing.lg)
                .padding(.vertical, AppSpacing.md)
            }
        }
        .preferredColorScheme(.dark)
        .sheet(isPresented: $showForgotPassword) {
            ForgotPasswordPlaceholder()
                .presentationDetents([.medium])
        }
        .alert("Login preview", isPresented: $showMockNotice) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Form validation passed. Backend authentication is not connected yet.")
        }
    }

    private func validateLogin() {
        emailError = nil
        passwordError = nil

        let trimmedEmail = email.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard trimmedEmail.contains("@"),
              let domain = trimmedEmail.split(separator: "@").last,
              domain.contains(".") else {
            emailError = "Please enter a valid email address."
            return
        }

        guard !password.isEmpty else {
            passwordError = "Please enter your password."
            return
        }

        showMockNotice = true
    }
}

private struct ForgotPasswordPlaceholder: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Reset your password")
                .font(.system(.title, design: .serif))

            Text("Password reset will be available when authentication is connected.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding(24)
    }
}

#Preview {
    LoginView(
        onBack: {},
        onSignUp: {}
    )
}
