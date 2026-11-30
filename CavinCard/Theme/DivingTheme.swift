import SwiftUI

/// John Hadley / Texas JDC Diving brand theme.
/// Deep ocean navy (#0B172A) + teal (#14B8A6) — professional, aquatic, premium.
struct DivingTheme: CardTheme {
    // Colors
    let ink = Color(red: 11 / 255, green: 23 / 255, blue: 42 / 255)      // #0B172A deep ocean
    let inkElevated = Color(red: 18 / 255, green: 32 / 255, blue: 52 / 255)
    let surface = Color(red: 20 / 255, green: 30 / 255, blue: 48 / 255)
    let surfaceRaised = Color(red: 26 / 255, green: 38 / 255, blue: 60 / 255)

    let accentDeep = Color(red: 6 / 255, green: 138 / 255, blue: 130 / 255)   // #068A82 deep teal
    let accent = Color(red: 20 / 255, green: 184 / 255, blue: 166 / 255)     // #14B8A6 teal
    let accentBright = Color(red: 136 / 255, green: 230 / 255, blue: 218 / 255)
    let accentPale = Color(red: 212 / 255, green: 240 / 255, blue: 236 / 255)

    let ivory = Color(red: 244 / 255, green: 243 / 255, blue: 239 / 255)
    let textSecondary = Color(red: 214 / 255, green: 217 / 255, blue: 223 / 255)
    let muted = Color(red: 148 / 255, green: 163 / 255, blue: 181 / 255)

    let accentLine = Color(red: 20 / 255, green: 184 / 255, blue: 166 / 255).opacity(0.28)
    let accentLineStrong = Color(red: 136 / 255, green: 230 / 255, blue: 218 / 255).opacity(0.55)
    let subtleLine = Color.white.opacity(0.10)

    // Gradients
    var brushedAccentGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 150 / 255, green: 220 / 255, blue: 208 / 255),
                Color(red: 78 / 255, green: 178 / 255, blue: 164 / 255),
                Color(red: 40 / 255, green: 140 / 255, blue: 130 / 255),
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
                Color(red: 11 / 255, green: 20 / 255, blue: 34 / 255),
                ink,
                Color(red: 6 / 255, green: 12 / 255, blue: 22 / 255),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    func condensed(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .default).width(.condensed)
    }
}
