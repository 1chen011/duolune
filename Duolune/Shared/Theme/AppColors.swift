
import SwiftUI

enum AppColors {
    // Backgrounds
    static let background = Color(hex: 0x070B18)
    static let surface = Color(hex: 0x151C38)

    // Brand
    static let moonMist = Color(hex: 0xEAF0FF)
    static let periwinkle = Color(hex: 0x8FA2FF)

    // Text
    static let textPrimary = Color(hex: 0xEAF0FF)
    static let textSecondary = Color(hex: 0x9AA3C7)
}

private extension Color {
    init(hex: UInt32) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: 1
        )
    }
}
