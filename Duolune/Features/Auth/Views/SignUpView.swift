
import SwiftUI

struct SignUpView: View {
    let onBack: () -> Void

    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""

    @State private var emailError: String?
    @State private var passwordError: String?
    @State private var confirmPasswordError: String?

    @State private var showMockNotice = false

    private var canSubmit: Bool {
        !email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        && !password.isEmpty
        && !confirmPassword.isEmpty
    }

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                header

                ScrollView {
                    VStack(alignment: .leading, spacing: AppSpacing.md) {
                        Text("Begin your first night")
                            .font(.system(.largeTitle, design: .serif))
                            .foregroundStyle(AppColors.textPrimary)
                            .padding(.top, AppSpacing.xl)

                        Text("Two voices, one private space.")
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
                            contentType: .newPassword
                        )

                        Text("At least 8 characters, including a number.")
                            .font(AppTypography.caption)
                            .foregroundStyle(AppColors.textSecondary)

                        DuoluneSecureField(
                            title: "Confirm password",
                            text: $confirmPassword,
                            errorMessage: confirmPasswordError,
                            contentType: .newPassword
                        )
                    }
                    .padding(.horizontal, AppSpacing.lg)
                }
                .scrollDismissesKeyboard(.interactively)

                footer
            }
        }
        .preferredColorScheme(.dark)
        .alert("Sign up preview", isPresented: $showMockNotice) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Validation passed. Account registration will be enabled when the backend is connected.")
        }
    }

    private var header: some View {
        HStack {
            Button(action: onBack) {
                Label("Log in", systemImage: "chevron.left")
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
    }

    private var footer: some View {
        VStack(spacing: AppSpacing.md) {
            DuoluneButton(
                title: "Create account",
                isDisabled: !canSubmit,
                action: validateSignUp
            )

            Text("By creating an account, you agree to our Terms and Privacy Policy.")
                .font(AppTypography.footnote)
                .foregroundStyle(AppColors.textSecondary)
                .multilineTextAlignment(.center)

            HStack(spacing: 4) {
                Text("Already have an account?")
                    .foregroundStyle(AppColors.textSecondary)

                Button("Log in", action: onBack)
                    .foregroundStyle(AppColors.periwinkle)
            }
            .font(AppTypography.footnote)
        }
        .padding(.horizontal, AppSpacing.lg)
        .padding(.vertical, AppSpacing.md)
    }

    private func validateSignUp() {
        emailError = nil
        passwordError = nil
        confirmPasswordError = nil

        let trimmedEmail = email.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        let emailParts = trimmedEmail.split(
            separator: "@",
            omittingEmptySubsequences: false
        )

        guard emailParts.count == 2,
              !emailParts[0].isEmpty,
              emailParts[1].contains(".") else {
            emailError = "Please enter a valid email address."
            return
        }

        guard password.count >= 8,
              password.contains(where: { $0.isNumber }) else {
            passwordError = "Use at least 8 characters and one number."
            return
        }

        guard password == confirmPassword else {
            confirmPasswordError = "Passwords don't match."
            return
        }

        showMockNotice = true
    }
}

#Preview {
    SignUpView(onBack: {})
}
