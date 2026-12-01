import Foundation
import SwiftUI

/// A digital business card client's identity. Conform once per client; the app
/// reads from `Brand.shared.identity` so a single codebase ships as any number
/// of branded apps (Chris Cavin, John Hadley, etc.) without forking.
protocol ClientIdentity {
    var fullName: String { get }
    var displayName: String { get }
    var firstName: String { get }
    var lastName: String { get }
    var title: String { get }
    var displayTitle: String { get }
    var company: String { get }
    var displayCompany: String { get }
    var tagline: String { get }
    var displayTagline: String { get }

    var phoneDisplay: String { get }
    var phoneE164: String { get }
    var phoneURL: URL { get }

    var email: String { get }
    var emailURL: URL { get }

    var profileURLString: String { get }
    var profileURL: URL { get }

    var websiteURLString: String { get }
    var websiteURL: URL { get }

    /// vCard file hosted alongside the live profile (optional).
    var vcardURL: URL? { get }
    /// Online intake / booking form (optional).
    var intakeURL: URL? { get }

    var coverage: String { get }
    var capabilities: [String] { get }

    /// Affiliation shown beneath capabilities (optional).
    var affiliationKicker: String? { get }
    var affiliationName: String? { get }
}

/// The active client brand, shared across views and services. Set once by the
/// `@main` entry point before views load. Defaults to the neutral commercial
/// template — not tied to any specific person.
@MainActor
final class Brand: ObservableObject {
    static let shared = Brand()

    var theme: any CardTheme = TemplateTheme()
    var identity: any ClientIdentity = TemplateIdentity()
}
