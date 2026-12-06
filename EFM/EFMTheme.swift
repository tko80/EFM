import SwiftUI

enum EFMTheme {
    static let blue = Color(red: 0.08, green: 0.39, blue: 0.88)
    static let deepBlue = Color(red: 0.04, green: 0.18, blue: 0.48)
    static let royalBlue = Color(red: 0.12, green: 0.28, blue: 0.68)
    static let paleBlue = Color(red: 0.92, green: 0.96, blue: 1.00)
    static let softBlue = Color(red: 0.85, green: 0.91, blue: 1.00)
    static let ink = Color(red: 0.08, green: 0.14, blue: 0.27)
    static let muted = Color(red: 0.43, green: 0.49, blue: 0.60)
    static let background = Color(red: 0.96, green: 0.98, blue: 1.00)
    static let card = Color.white
    static let success = Color(red: 0.10, green: 0.65, blue: 0.38)
    static let warning = Color(red: 0.92, green: 0.55, blue: 0.08)

    static func levelColor(_ level: String) -> Color {
        switch level {
        case "A1": return Color(red: 0.10, green: 0.56, blue: 0.92)
        case "A2": return Color(red: 0.08, green: 0.44, blue: 0.86)
        case "B1": return Color(red: 0.16, green: 0.36, blue: 0.82)
        case "B2": return Color(red: 0.24, green: 0.28, blue: 0.76)
        case "C1": return Color(red: 0.32, green: 0.20, blue: 0.68)
        case "C2": return Color(red: 0.06, green: 0.18, blue: 0.48)
        default: return blue
        }
    }
}
