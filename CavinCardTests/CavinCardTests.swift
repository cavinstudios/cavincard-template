import Contacts
import CoreImage
import XCTest
@testable import DigitalCardTemplate

@MainActor
final class DigitalCardTemplateTests: XCTestCase {
    func testTemplateIdentityDefaultsToNeutralCommercialBuild() {
        let identity = Brand.shared.identity
        // Default commercial template must not be tied to any specific person.
        XCTAssertEqual(identity.fullName, "Your Name")
        XCTAssertEqual(identity.title, "Founder")
        XCTAssertEqual(identity.company, "Your Business")
        XCTAssertEqual(identity.phoneDisplay, "+1 (555) 000-0000")
        XCTAssertEqual(identity.phoneE164, "+15550000000")
        XCTAssertEqual(identity.email, "hello@yourbusiness.com")
        XCTAssertEqual(identity.profileURLString, "https://yourbusiness.com/your-name/")
        XCTAssertEqual(identity.websiteURLString, "https://yourbusiness.com/")
        XCTAssertEqual(identity.coverage, "Your service area")
        XCTAssertFalse(identity.capabilities.isEmpty)
        XCTAssertNil(identity.affiliationKicker)
        XCTAssertNil(identity.affiliationName)
    }

    func testContactImportContainsOnlyVerifiedFields() {
        let contact = ContactImportService.makeClientContact()
        XCTAssertEqual(contact.givenName, "Your")
        XCTAssertEqual(contact.familyName, "Name")
        XCTAssertEqual(contact.organizationName, "Your Business")
        XCTAssertEqual(contact.jobTitle, "Founder")
        XCTAssertEqual(contact.phoneNumbers.first?.value.stringValue, "+15550000000")
        XCTAssertEqual(contact.emailAddresses.first?.value as String?, "hello@yourbusiness.com")
        XCTAssertTrue(contact.postalAddresses.isEmpty, "Must not invent a physical office address")
        let urls = contact.urlAddresses.map { $0.value as String }
        XCTAssertTrue(urls.contains("https://yourbusiness.com/your-name/"))
        XCTAssertTrue(urls.contains("https://yourbusiness.com/"))
        // Contact photo should be rendered from the brand emblem.
        XCTAssertNotNil(contact.imageData, "Contact photo should be generated from brand emblem")
    }

    func testQRCodeGeneratorDecodesToExactTemplateURL() throws {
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

    func testExampleClientsRemainBuildable() {
        // Example client conformances (John Hadley, Chris Cavin) must still satisfy
        // the ClientIdentity protocol so they can be white-labeled per customer.
        let john = JohnHadleyIdentity()
        XCTAssertEqual(john.fullName, "John Hadley")
        XCTAssertEqual(john.company, "Texas JDC Diving")

        let chris = CavinIdentity()
        XCTAssertEqual(chris.fullName, "Chris Cavin")
        XCTAssertEqual(chris.company, "Cavin Specialized Transport")
    }
}
