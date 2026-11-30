import Foundation

/// John Hadley — Texas JDC Diving. Professional scuba / dive charter brand
/// serving the Texas Gulf Coast.
struct JohnHadleyIdentity: ClientIdentity {
    let fullName = "John Hadley"
    let displayName = "JOHN HADLEY"
    let firstName = "John"
    let lastName = "Hadley"
    let title = "Owner / Master Diver"
    let displayTitle = "OWNER / MASTER DIVER"
    let company = "Texas JDC Diving"
    let displayCompany = "TEXAS JDC DIVING"
    let tagline = "Explore the Texas Gulf."
    let displayTagline = "EXPLORE THE TEXAS GULF."

    let phoneDisplay = "+1 (832) 286-6530"
    let phoneE164 = "+18322866530"
    let phoneURL = URL(string: "tel:+18322866530")!

    let email = "john@texasjdcdiving.com"
    let emailURL = URL(string: "mailto:john@texasjdcdiving.com")!

    let profileURLString = "https://texasjdcdiving.com/john-hadley/"
    let profileURL = URL(string: "https://texasjdcdiving.com/john-hadley/")!

    let websiteURLString = "https://texasjdcdiving.com/"
    let websiteURL = URL(string: "https://texasjdcdiving.com/")!

    let vcardURL: URL? = URL(string: "https://texasjdcdiving.com/john-hadley/john-hadley.vcf")
    let intakeURL: URL? = URL(string: "https://texasjdcdiving.com/book")

    let coverage = "Texas Gulf Coast — Galveston, Freeport & offshore rigs"
    let capabilities: [String] = [
        "Charter Dive Trips",
        "Certification & Training",
        "Guided Reef & Wreck Dives",
        "Night Diving",
        "Spearfishing Charters",
        "Equipment Rental",
        "Underwater Photography",
    ]

    let affiliationKicker = nil as String?
    let affiliationName = nil as String?
}
