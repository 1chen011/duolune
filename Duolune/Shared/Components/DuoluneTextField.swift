
import SwiftUI

struct DuoluneTextField: View {
    let title: String
    let placeholder: String

    @Binding var text: String

    var errorMessage: String? = nil
    var keyboardType: UIKeyboardType = .default
    var contentType: UITextContentType? = nil
    var submitLabel: SubmitLabel = .next

    @FocusState private var isFocused: Bool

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

            TextField(placeholder, text: $text)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.textPrimary)
                .tint(AppColors.periwinkle)
                .keyboardType(keyboardType)
                .textContentType(contentType)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(submitLabel)
                .focused($isFocused)
                .padding(.horizontal, AppSpacing.md)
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
                .accessibilityLabel(title)

            if let errorMessage, !errorMessage.isEmpty {
                Label(errorMessage, systemImage: "exclamationmark.circle")
                    .font(AppTypography.caption)
                    .foregroundStyle(Color(red: 1, green: 0.61, blue: 0.56))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: isFocused)
        .animation(.easeInOut(duration: 0.2), value: hasError)
    }
}

#Preview {
    @Previewable @State var email = ""

    ZStack {
        AppColors.background.ignoresSafeArea()

        VStack(spacing: AppSpacing.lg) {
            DuoluneTextField(
                title: "Email",
                placeholder: "you@example.com",
                text: $email,
                keyboardType: .emailAddress,
                contentType: .emailAddress
            )

            DuoluneTextField(
                title: "Email",
                placeholder: "you@example.com",
                text: $email,
                errorMessage: "Enter a valid email address.",
                keyboardType: .emailAddress
            )
        }
        .padding(AppSpacing.lg)
    }
}
