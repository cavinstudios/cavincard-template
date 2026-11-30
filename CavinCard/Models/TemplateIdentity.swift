import Foundation

/// Generic template client identity — the default commercial build.
/// Replace this with a per-client `ClientIdentity` conformance when white-labeling
/// for a specific customer (see `JohnHadleyIdentity` as an example).
struct TemplateIdentity: ClientIdentity {
    let fullName = "Your Name"
    let displayName = "YOUR NAME"
    let firstName = "Your"
    let lastName = "Name"
    let title = "Founder"
    let displayTitle = "FOUNDER"
    let company = "Your Business"
    let displayCompany = "YOUR BUSINESS"
    let tagline = "Your tagline here."
    let displayTagline = "YOUR TAGLINE HERE."

    let phoneDisplay = "+1 (555) 000-0000"
    let phoneE164 = "+15550000000"
    let phoneURL = URL(string: "tel:+15550000000")!

    let email = "hello@yourbusiness.com"
    let emailURL = URL(string: "mailto:hello@yourbusiness.com")!

    let profileURLString = "https://yourbusiness.com/your-name/"
    let profileURL = URL(string: "https://yourbusiness.com/your-name/")!

    let websiteURLString = "https://yourbusiness.com/"
    let websiteURL = URL(string: "https://yourbusiness.com/")!

    let vcardURL: URL? = nil
    let intakeURL: URL? = nil

    let coverage = "Your service area"
    let capabilities: [String] = [
        "Service One",
        "Service Two",
        "Service Three",
    ]

    let affiliationKicker: String? = nil
    let affiliationName: String? = nil
}
