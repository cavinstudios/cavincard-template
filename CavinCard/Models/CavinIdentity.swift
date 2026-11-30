import Foundation

/// Chris Cavin / Cavin Specialized Transport — preserved as the original client.
struct CavinIdentity: ClientIdentity {
    let fullName = "Chris Cavin"
    let displayName = "CHRIS CAVIN"
    let firstName = "Chris"
    let lastName = "Cavin"
    let title = "Chief Executive Officer"
    let displayTitle = "CHIEF EXECUTIVE OFFICER"
    let company = "Cavin Specialized Transport"
    let displayCompany = "CAVIN SPECIALIZED TRANSPORT"
    let tagline = "Built tough. Delivered right."
    let displayTagline = "BUILT TOUGH. DELIVERED RIGHT."

    let phoneDisplay = "541-261-0022"
    let phoneE164 = "+15412610022"
    let phoneURL = URL(string: "tel:+15412610022")!

    let email = "ccavin@cresttransinc.com"
    let emailURL = URL(string: "mailto:ccavin@cresttransinc.com")!

    let profileURLString = "https://cavinspecializedtransport.com/chris-cavin/"
    let profileURL = URL(string: "https://cavinspecializedtransport.com/chris-cavin/")!

    let websiteURLString = "https://cavinspecializedtransport.com/"
    let websiteURL = URL(string: "https://cavinspecializedtransport.com/")!

    let vcardURL: URL? = URL(string: "https://cavinspecializedtransport.com/chris-cavin/chris-cavin.vcf")
    let intakeURL: URL? = URL(string: "https://cavinspecializedtransport.com/intake")

    let coverage = "All 50 states, Mexico and Canada"
    let capabilities: [String] = [
        "Oversize & Heavy Haul",
        "Specialized Freight",
        "Time-Critical Delivery",
        "High-Value Cargo",
        "White-Glove Handling",
        "Dedicated Capacity",
        "Hazmat Transport",
    ]

    let affiliationKicker: String? = "IN ASSOCIATION WITH"
    let affiliationName: String? = "CREST TRANSPORTATION LOGISTICS LLC"
}
