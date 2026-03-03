import SwiftUI

enum AppColor {
    static let background = Color(hex: "#F5F7FB")
    static let cardBackground = Color.white
    static let primary = Color(hex: "#4E67FF")
    static let secondaryText = Color(hex: "#6A7285")
    static let titleText = Color(hex: "#1A1F2E")

    static let lowPriority = Color(hex: "#34C759")
    static let mediumPriority = Color(hex: "#FF9F0A")
    static let highPriority = Color(hex: "#FF3B30")
}

extension Color {
    init(hex: String) {
        let sanitized = hex.replacingOccurrences(of: "#", with: "")
        var int: UInt64 = 0
        Scanner(string: sanitized).scanHexInt64(&int)

        let r, g, b: UInt64
        switch sanitized.count {
        case 6:
            (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (255, 255, 255)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: 1
        )
    }
}
