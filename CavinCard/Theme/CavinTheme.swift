import SwiftUI

/// Cavin Specialized Transport brand theme — migrated to the CardTheme
/// protocol so the original client can ship from the same white-label codebase.
struct CavinTheme: CardTheme {
    let ink = Color(red: 8 / 255, green: 10 / 255, blue: 14 / 255)
    let inkElevated = Color(red: 15 / 255, green: 18 / 255, blue: 25 / 255)
    let surface = Color(red: 17 / 255, green: 21 / 255, blue: 29 / 255)
    let surfaceRaised = Color(red: 22 / 255, green: 27 / 255, blue: 37 / 255)

    let accentDeep = Color(red: 156 / 255, green: 122 / 255, blue: 61 / 255)
    let accent = Color(red: 201 / 255, green: 165 / 255, blue: 97 / 255)
    let accentBright = Color(red: 231 / 255, green: 204 / 255, blue: 146 / 255)
    let accentPale = Color(red: 243 / 255, green: 223 / 255, blue: 177 / 255)

    let ivory = Color(red: 244 / 255, green: 243 / 255, blue: 239 / 255)
    let textSecondary = Color(red: 214 / 255, green: 217 / 255, blue: 223 / 255)
    let muted = Color(red: 166 / 255, green: 173 / 255, blue: 184 / 255)

    let accentLine = Color(red: 212 / 255, green: 178 / 255, blue: 114 / 255).opacity(0.28)
    let accentLineStrong = Color(red: 231 / 255, green: 204 / 255, blue: 146 / 255).opacity(0.55)
    let subtleLine = Color.white.opacity(0.10)

    // Gradients (computed so they can reference other color properties)
    var brushedAccentGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 237 / 255, green: 214 / 255, blue: 160 / 255),
                Color(red: 204 / 255, green: 167 / 255, blue: 98 / 255),
                Color(red: 181 / 255, green: 141 / 255, blue: 70 / 255),
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    var topEdgeGradient: LinearGradient {
        LinearGradient(
            colors: [
                accentDeep.opacity(0.15),
                accent,
                accentPale,
                accent,
                accentDeep.opacity(0.15),
            ],
            startPoint: .leading,
            endPoint: .trailing
        )
    }

    var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 11 / 255, green: 13 / 255, blue: 18 / 255),
                ink,
                Color(red: 6 / 255, green: 7 / 255, blue: 10 / 255),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    func condensed(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .default).width(.condensed)
    }
}
