import Contacts
import ContactsUI
import SwiftUI

enum ContactImportService {
    /// Builds the verified contact for the active client.
    @MainActor
    static func makeClientContact() -> CNMutableContact {
        let contact = CNMutableContact()
        contact.givenName = Brand.shared.identity.firstName
        contact.familyName = Brand.shared.identity.lastName
        contact.organizationName = Brand.shared.identity.company
        contact.jobTitle = Brand.shared.identity.title

        contact.phoneNumbers = [
            CNLabeledValue(
                label: CNLabelPhoneNumberMobile,
                value: CNPhoneNumber(stringValue: Brand.shared.identity.phoneE164)
            )
        ]

        contact.emailAddresses = [
            CNLabeledValue(
                label: CNLabelWork,
                value: Brand.shared.identity.email as NSString
            )
        ]

        var urlLabels: [String] = [Brand.shared.identity.profileURLString]
        if let website = Brand.shared.identity.websiteURLString as String? {
            urlLabels.append(website)
        }
        contact.urlAddresses = urlLabels.enumerated().map { index, urlString in
            CNLabeledValue(
                label: index == 0 ? "Digital Card" : "Website",
                value: urlString as NSString
            )
        }

        // Render the programmatic brand emblem as the contact photo.
        contact.imageData = BrandEmblemRenderer.renderPNG(dimension: 512)

        return contact
    }
}

struct NewContactSheet: UIViewControllerRepresentable {
    @Environment(\.dismiss) private var dismiss

    private var identity: any ClientIdentity { Brand.shared.identity }

    func makeCoordinator() -> Coordinator {
        Coordinator(dismiss: dismiss)
    }

    func makeUIViewController(context: Context) -> UINavigationController {
        let vc = CNContactViewController(forNewContact: ContactImportService.makeClientContact())
        vc.delegate = context.coordinator
        vc.title = "Save \(identity.fullName) Contact"
        let nav = UINavigationController(rootViewController: vc)
        nav.overrideUserInterfaceStyle = .dark
        return nav
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {}

    final class Coordinator: NSObject, CNContactViewControllerDelegate {
        let dismiss: DismissAction

        init(dismiss: DismissAction) {
            self.dismiss = dismiss
        }

        func contactViewController(_ viewController: CNContactViewController, didCompleteWith contact: CNContact?) {
            dismiss()
        }
    }
}

// MARK: - Emblem renderer (shared contact photo / poster source)

/// Renders the brand emblem to a PNG for use as a contact photo.
enum BrandEmblemRenderer {
    @MainActor
    static func renderPNG(dimension: CGFloat = 512) -> Data? {
        let renderer = ImageRenderer(content: BrandEmblemView())
        renderer.scale = UIScreen.main.scale
        guard let image = renderer.uiImage else { return nil }
        let targetSize = CGSize(width: dimension, height: dimension)
        let format = UIGraphicsImageRendererFormat()
        format.scale = renderer.scale
        let resized = UIGraphicsImageRenderer(size: targetSize, format: format).image { _ in
            image.draw(in: CGRect(origin: .zero, size: targetSize))
        }
        return resized.pngData()
    }
}

/// Standalone brand emblem view (used by views and the contact service).
/// Neutral geometric badge design suitable for any client brand.
struct BrandEmblemView: View {
    private var theme: any CardTheme { Brand.shared.theme }
    var body: some View {
        ZStack {
            Circle()
                .stroke(theme.accentLineStrong, lineWidth: 2)
            Circle()
                .fill(Color.white.opacity(0.03))
            // Inner accent ring
            Circle()
                .stroke(theme.accent, lineWidth: 2.5)
                .padding(4)
            // Center dot mark
            Circle()
                .fill(theme.accentBright)
                .frame(width: 4, height: 4)
        }
        .frame(width: 30, height: 30)
    }
}

/// Standalone contact-poster background view.
struct BrandContactPosterView: View {
    private var theme: any CardTheme { Brand.shared.theme }
    var body: some View {
        ZStack {
            theme.backgroundGradient
            ForEach(0..<6, id: \.self) { i in
                RoundedRectangle(cornerRadius: 2)
                    .fill(theme.accent.opacity(0.06))
                    .frame(width: 2)
                    .frame(maxHeight: .infinity, alignment: .top)
                    .padding(.horizontal, CGFloat(i) * 44)
            }
            VStack(spacing: 0) {
                theme.topEdgeGradient.frame(height: 60)
                Spacer(minLength: 0)
                theme.topEdgeGradient.frame(height: 60)
            }
        }
    }
}
