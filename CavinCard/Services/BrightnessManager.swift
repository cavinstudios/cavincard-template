import UIKit

@MainActor
final class BrightnessManager: ObservableObject {
    private var previousBrightness: CGFloat?

    func boostForScanning(target: CGFloat = 0.90) {
        guard previousBrightness == nil else { return }
        let screen = UIScreen.main
        previousBrightness = screen.brightness
        if screen.brightness < target {
            screen.brightness = target
        }
    }

    func restore() {
        guard let saved = previousBrightness else { return }
        UIScreen.main.brightness = saved
        previousBrightness = nil
    }
}
