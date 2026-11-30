import SwiftUI

/// A brand theme for a digital card app. Conform and register an instance under
/// `Theme.current` from each app target's entry point so every view renders the
/// active client's colors, typography and gradients without hard-coded client data.
protocol CardTheme {
    // Colors
    var ink: Color { get }
    var inkElevated: Color { get }
    var surface: Color { get }
    var surfaceRaised: Color { get }
    var accentDeep: Color { get }
    var accent: Color { get }
    var accentBright: Color { get }
    var accentPale: Color { get }
    var ivory: Color { get }
    var textSecondary: Color { get }
    var muted: Color { get }
    var accentLine: Color { get }
    var accentLineStrong: Color { get }
    var subtleLine: Color { get }

    // Gradients
    var brushedAccentGradient: LinearGradient { get }
    var topEdgeGradient: LinearGradient { get }
    var backgroundGradient: LinearGradient { get }

    // Typography
    func condensed(_ size: CGFloat, weight: Font.Weight) -> Font
}

/// The active client's theme, set by each `@main` app target before its views load.
enum Theme {
    static var current: any CardTheme = CavinTheme()
}
