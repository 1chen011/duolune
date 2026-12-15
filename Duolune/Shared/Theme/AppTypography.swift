
import SwiftUI

enum AppTypography {
    // Display

    static let largeTitle: Font = .system(
        size: 36,
        weight: .semibold,
        design: .rounded
    )

    static let title: Font = .system(
        size: 28,
        weight: .semibold
    )

    static let sectionTitle: Font = .system(
        size: 22,
        weight: .semibold
    )

    // Body

    static let body: Font = .system(
        .body,
        design: .default
    )

    static let bodyEmphasized: Font = .system(
        .body,
        design: .default,
        weight: .medium
    )

    static let callout: Font = .system(.callout)

    // Supporting Text

    static let caption: Font = .system(.caption)

    static let footnote: Font = .system(.footnote)

    // Buttons

    static let button: Font = .system(
        .headline,
        design: .default,
        weight: .semibold
    )
}
