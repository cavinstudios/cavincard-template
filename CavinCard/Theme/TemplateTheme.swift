import SwiftUI

/// Neutral professional template theme — the default commercial build.
/// Replace this with a per-client `CardTheme` conformance when white-labeling
/// for a specific customer (see `DivingTheme` / `CavinTheme` as examples).
struct TemplateTheme: CardTheme {
    // Colors — clean slate & steel, professional and industry-neutral
    let ink = Color(red: 12 / 255, green: 17 / 255, blue: 27 / 255)      // deep slate
    let inkElevated = Color(red: 20 / 255, green: 27 / 255, blue: 40 / 255)
    let surface = Color(red: 24 / 255, green: 32 / 255, blue: 48 / 255)
    let surfaceRaised = Color(red: 30 / 255, green: 40 / 255, blue: 58 / 255)

    let accentDeep = Color(red: 14 / 255, green: 130 / 255, blue: 118 / 255)   // teal-green
    let accent = Color(red: 22 / 255, green: 163 / 255, blue: 148 / 255)
    let accentBright = Color(red: 153 / 255, green: 221 / 255, blue: 210 / 255)
    let accentPale = Color(red: 216 / 255, green: 238 / 255, blue: 234 / 255)

    let ivory = Color(red: 244 / 255, green: 243 / 255, blue: 239 / 255)
    let textSecondary = Color(red: 214 / 255, green: 217 / 255, blue: 223 / 255)
    let muted = Color(red: 148 / 255, green: 163 / 255, blue: 181 / 255)

    let accentLine = Color(red: 22 / 255, green: 163 / 255, blue: 148 / 255).opacity(0.28)
    let accentLineStrong = Color(red: 153 / 255, green: 221 / 255, blue: 210 / 255).opacity(0.55)
    let subtleLine = Color.white.opacity(0.10)

    // Gradients
    var brushedAccentGradient: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 160 / 255, green: 218 / 255, blue: 206 / 255),
                Color(red: 82 / 255, green: 172 / 255, blue: 158 / 255),
                Color(red: 44 / 255, green: 126 / 255, blue: 115 / 255),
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
                Color(red: 12 / 255, green: 17 / 255, blue: 27 / 255),
                ink,
                Color(red: 8 / 255, green: 11 / 255, blue: 18 / 255),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    func condensed(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .default).width(.condensed)
    }
}
