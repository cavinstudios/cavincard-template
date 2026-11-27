import SwiftUI

enum CavinTheme {
    static let ink = Color(red: 8 / 255, green: 10 / 255, blue: 14 / 255)
    static let inkElevated = Color(red: 15 / 255, green: 18 / 255, blue: 25 / 255)
    static let surface = Color(red: 17 / 255, green: 21 / 255, blue: 29 / 255)
    static let surfaceRaised = Color(red: 22 / 255, green: 27 / 255, blue: 37 / 255)

    static let goldDeep = Color(red: 156 / 255, green: 122 / 255, blue: 61 / 255)
    static let gold = Color(red: 201 / 255, green: 165 / 255, blue: 97 / 255)
    static let goldBright = Color(red: 231 / 255, green: 204 / 255, blue: 146 / 255)
    static let goldPale = Color(red: 243 / 255, green: 223 / 255, blue: 177 / 255)

    static let ivory = Color(red: 244 / 255, green: 243 / 255, blue: 239 / 255)
    static let textSecondary = Color(red: 214 / 255, green: 217 / 255, blue: 223 / 255)
    static let muted = Color(red: 166 / 255, green: 173 / 255, blue: 184 / 255)

    static let goldLine = Color(red: 212 / 255, green: 178 / 255, blue: 114 / 255).opacity(0.28)
    static let goldLineStrong = Color(red: 231 / 255, green: 204 / 255, blue: 146 / 255).opacity(0.55)
    static let subtleLine = Color.white.opacity(0.10)

    static let brushedGoldGradient = LinearGradient(
        colors: [
            Color(red: 237 / 255, green: 214 / 255, blue: 160 / 255),
            Color(red: 204 / 255, green: 167 / 255, blue: 98 / 255),
            Color(red: 181 / 255, green: 141 / 255, blue: 70 / 255),
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let topEdgeGradient = LinearGradient(
        colors: [
            goldDeep.opacity(0.15),
            gold,
            goldPale,
            gold,
            goldDeep.opacity(0.15),
        ],
        startPoint: .leading,
        endPoint: .trailing
    )

    static let backgroundGradient = LinearGradient(
        colors: [
            Color(red: 11 / 255, green: 13 / 255, blue: 18 / 255),
            ink,
            Color(red: 6 / 255, green: 7 / 255, blue: 10 / 255),
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    static func condensed(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .default).width(.condensed)
    }
}
