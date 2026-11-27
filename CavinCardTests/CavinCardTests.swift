import Contacts
import CoreImage
import XCTest
@testable import CavinCard

final class CavinCardTests: XCTestCase {
    func testVerifiedExecutiveIdentityConstants() {
        XCTAssertEqual(ExecutiveIdentity.fullName, "Chris Cavin")
        XCTAssertEqual(ExecutiveIdentity.title, "Chief Executive Officer")
        XCTAssertEqual(ExecutiveIdentity.company, "Cavin Specialized Transport")
        XCTAssertEqual(ExecutiveIdentity.phoneDisplay, "541-261-0022")
        XCTAssertEqual(ExecutiveIdentity.phoneE164, "+15412610022")
        XCTAssertEqual(ExecutiveIdentity.email, "ccavin@cresttransinc.com")
        XCTAssertEqual(ExecutiveIdentity.profileURLString, "https://cavinspecializedtransport.com/chris-cavin/")
        XCTAssertEqual(ExecutiveIdentity.websiteURLString, "https://cavinspecializedtransport.com/")
        XCTAssertEqual(ExecutiveIdentity.capabilities.count, 7)
    }

    func testContactImportContainsOnlyVerifiedFields() {
        let contact = ContactImportService.makeExecutiveContact()
        XCTAssertEqual(contact.givenName, "Chris")
        XCTAssertEqual(contact.familyName, "Cavin")
        XCTAssertEqual(contact.organizationName, "Cavin Specialized Transport")
        XCTAssertEqual(contact.jobTitle, "Chief Executive Officer")
        XCTAssertEqual(contact.phoneNumbers.first?.value.stringValue, "+15412610022")
        XCTAssertEqual(contact.emailAddresses.first?.value as String?, "ccavin@cresttransinc.com")
        XCTAssertTrue(contact.postalAddresses.isEmpty, "Must not invent a physical office address")
        let urls = contact.urlAddresses.map { $0.value as String }
        XCTAssertTrue(urls.contains("https://cavinspecializedtransport.com/chris-cavin/"))
        XCTAssertTrue(urls.contains("https://cavinspecializedtransport.com/"))
    }

    func testQRCodeGeneratorDecodesToExactExecutiveURL() throws {
        let image = try XCTUnwrap(QRCodeGenerator.makeQRCodeImage(for: ExecutiveIdentity.profileURLString, dimension: 512))
        let cgImage = try XCTUnwrap(image.cgImage)
        let ciImage = CIImage(cgImage: cgImage)
        let context = CIContext(options: [.useSoftwareRenderer: true])
        let detector = try XCTUnwrap(
            CIDetector(ofType: CIDetectorTypeQRCode, context: context, options: [CIDetectorAccuracy: CIDetectorAccuracyHigh])
        )
        let features = detector.features(in: ciImage).compactMap { $0 as? CIQRCodeFeature }
        XCTAssertEqual(features.first?.messageString, ExecutiveIdentity.profileURLString)
    }

    func testCustomContactPosterAssetLoadsAtFullResolution() throws {
        let poster = try XCTUnwrap(UIImage(named: "ContactPoster"), "ContactPoster asset missing from bundle")
        let cg = try XCTUnwrap(poster.cgImage)
        XCTAssertEqual(cg.width, 1290)
        XCTAssertEqual(cg.height, 2796)
    }
}
