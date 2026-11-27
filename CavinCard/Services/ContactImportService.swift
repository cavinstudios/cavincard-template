import Contacts
import ContactsUI
import SwiftUI

enum ContactImportService {
    /// Builds the verified CNMutableContact for Chris Cavin matching Section 2 exactly.
    static func makeExecutiveContact() -> CNMutableContact {
        let contact = CNMutableContact()
        contact.givenName = ExecutiveIdentity.firstName
        contact.familyName = ExecutiveIdentity.lastName
        contact.organizationName = ExecutiveIdentity.company
        contact.jobTitle = ExecutiveIdentity.title

        contact.phoneNumbers = [
            CNLabeledValue(
                label: CNLabelPhoneNumberMobile,
                value: CNPhoneNumber(stringValue: ExecutiveIdentity.phoneE164)
            )
        ]

        contact.emailAddresses = [
            CNLabeledValue(
                label: CNLabelWork,
                value: ExecutiveIdentity.email as NSString
            )
        ]

        contact.urlAddresses = [
            CNLabeledValue(
                label: "Executive Card",
                value: ExecutiveIdentity.profileURLString as NSString
            ),
            CNLabeledValue(
                label: CNLabelURLAddressHomePage,
                value: ExecutiveIdentity.websiteURLString as NSString
            ),
        ]

        if let emblemImage = UIImage(named: "CavinEmblem"),
           let pngData = emblemImage.pngData() {
            contact.imageData = pngData
        }

        return contact
    }
}

struct NewContactSheet: UIViewControllerRepresentable {
    @Environment(\.dismiss) private var dismiss

    func makeCoordinator() -> Coordinator {
        Coordinator(dismiss: dismiss)
    }

    func makeUIViewController(context: Context) -> UINavigationController {
        let vc = CNContactViewController(forNewContact: ContactImportService.makeExecutiveContact())
        vc.delegate = context.coordinator
        vc.title = "Save Executive Contact"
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
