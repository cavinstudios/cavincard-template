import CoreImage
import UIKit

enum QRCodeGenerator {
    /// Generates a crisp obsidian-on-ivory ISO/IEC 18004 QR code UIImage for the given URL string.
    static func makeQRCodeImage(for string: String, dimension: CGFloat = 600) -> UIImage? {
        guard let filter = CIFilter(name: "CIQRCodeGenerator"),
              let data = string.data(using: .utf8) else {
            return nil
        }
        filter.setValue(data, forKey: "inputMessage")
        filter.setValue("Q", forKey: "inputCorrectionLevel")

        guard let outputImage = filter.outputImage else { return nil }

        // Recolor black -> obsidian (#080A0E) and white -> warm ivory (#F7F5F0)
        guard let colorFilter = CIFilter(name: "CIFalseColor") else { return nil }
        colorFilter.setValue(outputImage, forKey: kCIInputImageKey)
        colorFilter.setValue(CIColor(red: 8 / 255, green: 10 / 255, blue: 14 / 255), forKey: "inputColor0")
        colorFilter.setValue(CIColor(red: 247 / 255, green: 245 / 255, blue: 240 / 255), forKey: "inputColor1")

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
