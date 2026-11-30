import Contacts
import CoreImage
import XCTest
@testable import TexasJDCDivingCard

@MainActor
final class TexasJDCDivingCardTests: XCTestCase {
    func testVerifiedClientIdentityConstants() {
        let identity = Brand.shared.identity
        XCTAssertEqual(identity.fullName, "John Hadley")
        XCTAssertEqual(identity.title, "Owner / Master Diver")
        XCTAssertEqual(identity.company, "Texas JDC Diving")
        XCTAssertEqual(identity.phoneDisplay, "+1 (832) 286-6530")
        XCTAssertEqual(identity.phoneE164, "+18322866530")
        XCTAssertEqual(identity.email, "john@texasjdcdiving.com")
        XCTAssertEqual(identity.profileURLString, "https://texasjdcdiving.com/john-hadley/")
        XCTAssertEqual(identity.websiteURLString, "https://texasjdcdiving.com/")
        XCTAssertEqual(identity.coverage, "Texas Gulf Coast — Galveston, Freeport & offshore rigs")
        XCTAssertFalse(identity.capabilities.isEmpty)
        XCTAssertNil(identity.affiliationKicker)
        XCTAssertNil(identity.affiliationName)
    }

    func testContactImportContainsOnlyVerifiedFields() {
        let contact = ContactImportService.makeClientContact()
        XCTAssertEqual(contact.givenName, "John")
        XCTAssertEqual(contact.familyName, "Hadley")
        XCTAssertEqual(contact.organizationName, "Texas JDC Diving")
        XCTAssertEqual(contact.jobTitle, "Owner / Master Diver")
        XCTAssertEqual(contact.phoneNumbers.first?.value.stringValue, "+18322866530")
        XCTAssertEqual(contact.emailAddresses.first?.value as String?, "john@texasjdcdiving.com")
        XCTAssertTrue(contact.postalAddresses.isEmpty, "Must not invent a physical office address")
        let urls = contact.urlAddresses.map { $0.value as String }
        XCTAssertTrue(urls.contains("https://texasjdcdiving.com/john-hadley/"))
        XCTAssertTrue(urls.contains("https://texasjdcdiving.com/"))
        // Contact photo should be rendered from the brand emblem.
        XCTAssertNotNil(contact.imageData, "Contact photo should be generated from brand emblem")
    }

    func testQRCodeGeneratorDecodesToExactClientURL() throws {
        let image = try XCTUnwrap(QRCodeGenerator.makeQRCodeImage(for: Brand.shared.identity.profileURLString, dimension: 512))
        let cgImage = try XCTUnwrap(image.cgImage)
        let ciImage = CIImage(cgImage: cgImage)
        let context = CIContext(options: [.useSoftwareRenderer: true])
        let detector = try XCTUnwrap(
            CIDetector(ofType: CIDetectorTypeQRCode, context: context, options: [CIDetectorAccuracy: CIDetectorAccuracyHigh])
        )
        let features = detector.features(in: ciImage).compactMap { $0 as? CIQRCodeFeature }
        XCTAssertEqual(features.first?.messageString, Brand.shared.identity.profileURLString)
    }

    func testBrandEmblemRendersContactPhoto() throws {
        let data = try XCTUnwrap(BrandEmblemRenderer.renderPNG(dimension: 512))
        XCTAssertGreaterThan(data.count, 0, "Rendered emblem data should be non-empty")
    }

    func testCavinIdentityPreserved() {
        // The original Cavin Specialized Transport client must remain buildable.
        let cavin = CavinIdentity()
        XCTAssertEqual(cavin.fullName, "Chris Cavin")
        XCTAssertEqual(cavin.company, "Cavin Specialized Transport")
        XCTAssertEqual(cavin.affiliationKicker, "IN ASSOCIATION WITH")
        XCTAssertEqual(cavin.affiliationName, "CREST TRANSPORTATION LOGISTICS LLC")
    }
}
