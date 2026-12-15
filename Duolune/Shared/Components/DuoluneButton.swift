
import SwiftUI

enum DuoluneButtonStyle {
    case primary
    case secondary
}

struct DuoluneButton: View {
    let title: String
    var style: DuoluneButtonStyle = .primary
    var isLoading = false
    var isDisabled = false
    var action: () -> Void

    private var isUnavailable: Bool {
        isLoading || isDisabled
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: AppSpacing.xs) {
                if isLoading {
                    ProgressView()
                        .tint(foregroundColor)
                        .accessibilityHidden(true)
                }

                Text(isLoading ? loadingTitle : title)
                    .font(AppTypography.button)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 56)
            .padding(.horizontal, AppSpacing.md)
            .padding(.vertical, AppSpacing.xs)
        }
        .buttonStyle(DuolunePressStyle())
        .foregroundStyle(foregroundColor)
        .background(
            RoundedRectangle(
                cornerRadius: AppRadius.large
            )
            .fill(backgroundColor)
        )
        .overlay {
            RoundedRectangle(
                cornerRadius: AppRadius.large
            )
            .strokeBorder(
                style == .secondary
                    ? AppColors.periwinkle.opacity(0.25)
                    : .clear,
                lineWidth: 1
            )
        }
        .opacity(isUnavailable ? 0.45 : 1)
        .disabled(isUnavailable)
        .accessibilityLabel(title)
        .accessibilityValue(isLoading ? "Loading" : "")
    }

    private var loadingTitle: String {
        switch title.lowercased() {
        case "log in":
            return "Signing in..."
        case "create account":
            return "Creating account..."
        default:
            return "Please wait..."
        }
    }

    private var backgroundColor: Color {
        switch style {
        case .primary:
            return AppColors.moonMist
        case .secondary:
            return AppColors.surface
        }
    }

    private var foregroundColor: Color {
        switch style {
        case .primary:
            return AppColors.background
        case .secondary:
            return AppColors.textPrimary
        }
    }
}

private struct DuolunePressStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(
                configuration.isPressed && !reduceMotion
                    ? 0.98 : 1
            )
            .animation(
                reduceMotion ? nil : .easeOut(duration: 0.15),
                value: configuration.isPressed
            )
    }
}


#Preview {
    ZStack {
        AppColors.background.ignoresSafeArea()

        VStack(spacing: AppSpacing.md) {
            DuoluneButton(
                title: "Continue with Email",
                action: {}
            )

            DuoluneButton(
                title: "Sign in",
                style: .secondary,
                action: {}
            )

            DuoluneButton(
                title: "Log in",
                isLoading: true,
                action: {}
            )

            DuoluneButton(
                title: "Continue",
                isDisabled: true,
                action: {}
            )
        }
        .padding(AppSpacing.lg)
    }
}
