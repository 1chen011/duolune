
import SwiftUI

struct WelcomeView: View {
    let onEmailContinue: () -> Void

    var body: some View {
        ZStack {
            AppColors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: AppSpacing.lg) {
                    LunarLogoView(
                        size: 150,
                        illuminatedCount: 15,
                        animateOnAppear: true
                    )

                    Text("Duolune")
                        .font(
                            .system(
                                size: 54,
                                weight: .regular,
                                design: .serif
                            )
                        )
                        .foregroundStyle(AppColors.textPrimary)
                        .minimumScaleFactor(0.8)
                        .lineLimit(1)

                    Text(
                        "Two lives. Different perspectives.\nUnder the same moon."
                    )
                    .font(.system(.title3, design: .serif))
                    .italic()
                    .foregroundStyle(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, AppSpacing.md)
                }

                Spacer()

                VStack(spacing: AppSpacing.sm) {
                    DuoluneButton(
                        title: "Continue with Apple",
                        action: {
                            // TODO: Integrate Sign in with Apple.
                        }
                    )

                    DuoluneButton(
                        title: "Continue with Email",
                        style: .secondary,
                        action: onEmailContinue
                    )

                    Text(
                        "By continuing you agree to our Terms and Privacy Policy."
                    )
                    .font(AppTypography.footnote)
                    .foregroundStyle(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, AppSpacing.sm)
                }
            }
            .padding(.horizontal, AppSpacing.lg)
            .padding(.bottom, AppSpacing.lg)
        }
    }
}

#Preview {
    WelcomeView(onEmailContinue: {})
}
