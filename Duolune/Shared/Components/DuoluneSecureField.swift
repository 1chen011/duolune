
import SwiftUI

struct DuoluneSecureField: View {
    let title: String

    @Binding var text: String

    var errorMessage: String? = nil
    var contentType: UITextContentType = .password
    var submitLabel: SubmitLabel = .done

    @State private var isPasswordVisible = false

    @FocusState private var isSecureFocused: Bool
    @FocusState private var isPlainFocused: Bool

    private var isFocused: Bool {
        isSecureFocused || isPlainFocused
    }

    private var hasError: Bool {
        guard let errorMessage else { return false }
        return !errorMessage.isEmpty
    }

    private var borderColor: Color {
        if hasError {
            return .red.opacity(0.8)
        }

        return isFocused
            ? AppColors.periwinkle
            : AppColors.periwinkle.opacity(0.24)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            Text(title)
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.textSecondary)

            HStack(spacing: AppSpacing.xs) {
                Group {
                    if isPasswordVisible {
                        TextField(title, text: $text)
                            .focused($isPlainFocused)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                    } else {
                        SecureField(title, text: $text)
                            .focused($isSecureFocused)
                    }
                }
                .font(AppTypography.body)
                .foregroundStyle(AppColors.textPrimary)
                .tint(AppColors.periwinkle)
                .textContentType(contentType)
                .submitLabel(submitLabel)

                Button {
                    let wasFocused = isFocused
                    isPasswordVisible.toggle()

                    if wasFocused {
                        if isPasswordVisible {
                            isPlainFocused = true
                        } else {
                            isSecureFocused = true
                        }
                    }
                } label: {
                    Image(
                        systemName: isPasswordVisible
                            ? "eye.slash"
                            : "eye"
                    )
                    .font(.system(size: 18))
                    .foregroundStyle(AppColors.textSecondary)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(
                    isPasswordVisible
                        ? "Hide password"
                        : "Show password"
                )
            }
            .padding(.leading, AppSpacing.md)
            .padding(.trailing, AppSpacing.xs)
            .frame(minHeight: 56)
            .background(
                RoundedRectangle(
                    cornerRadius: AppRadius.large
                )
                .fill(AppColors.surface)
            )
            .overlay {
                RoundedRectangle(
                    cornerRadius: AppRadius.large
                )
                .strokeBorder(borderColor, lineWidth: 1)
            }
            .shadow(
                color: isFocused
                    ? AppColors.periwinkle.opacity(0.14)
                    : .clear,
                radius: 8
            )

            if let errorMessage, !errorMessage.isEmpty {
                Label(
                    errorMessage,
                    systemImage: "exclamationmark.circle"
                )
                .font(AppTypography.caption)
                .foregroundStyle(
                    Color(red: 1, green: 0.61, blue: 0.56)
                )
                .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

#Preview {
    @Previewable @State var password = ""

    ZStack {
        AppColors.background.ignoresSafeArea()

        VStack(spacing: AppSpacing.lg) {
            DuoluneSecureField(
                title: "Password",
                text: $password
            )

            DuoluneSecureField(
                title: "Confirm password",
                text: $password,
                errorMessage: "Passwords don't match.",
                contentType: .newPassword
            )
        }
        .padding(AppSpacing.lg)
    }
}
