import CoreImage
import SwiftUI
import UIKit

enum QRCodeGenerator {
    /// Generates a crisp QR code UIImage for the given URL string, recolored to
    /// match the active client theme (dark modules, light background).
    static func makeQRCodeImage(
        for string: String,
        dimension: CGFloat = 600,
        darkColor: Color = Color(red: 8 / 255, green: 10 / 255, blue: 14 / 255),
        lightColor: Color = Color(red: 247 / 255, green: 245 / 255, blue: 240 / 255)
    ) -> UIImage? {
        guard let filter = CIFilter(name: "CIQRCodeGenerator"),
              let data = string.data(using: .utf8) else {
            return nil
        }
        filter.setValue(data, forKey: "inputMessage")
        filter.setValue("Q", forKey: "inputCorrectionLevel")

        guard let outputImage = filter.outputImage else { return nil }

        guard let colorFilter = CIFilter(name: "CIFalseColor") else { return nil }
        colorFilter.setValue(outputImage, forKey: kCIInputImageKey)
        colorFilter.setValue(CIColor(color: UIColor(darkColor)), forKey: "inputColor0")
        colorFilter.setValue(CIColor(color: UIColor(lightColor)), forKey: "inputColor1")

        guard let colored = colorFilter.outputImage else { return nil }

        let extent = colored.extent.integral
        let scale = max(1, floor(dimension / max(extent.width, extent.height)))
        let scaled = colored.transformed(by: CGAffineTransform(scaleX: scale, y: scale))

        let context = CIContext(options: [.useSoftwareRenderer: false])
        guard let cgImage = context.createCGImage(scaled, from: scaled.extent) else {
            return nil
        }
        return UIImage(cgImage: cgImage)
    }
}
