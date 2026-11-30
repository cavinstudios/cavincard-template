import SwiftUI

@main
struct CavinCardApp: App {
    /// The brand this build ships as. By default this is the neutral commercial
    /// template (not tied to any person). To white-label for a specific client,
    /// set `Brand.shared.theme = <Client>Theme()` and
    /// `Brand.shared.identity = <Client>Identity()` here (see `TemplateIdentity`,
    /// `JohnHadleyIdentity`, `CavinIdentity` as examples).
    @StateObject private var router = AppRouter.shared

    init() {
        // Default to the neutral commercial template.
        Brand.shared.theme = TemplateTheme()
        Brand.shared.identity = TemplateIdentity()

        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(red: 12 / 255, green: 17 / 255, blue: 27 / 255, alpha: 1)
        appearance.shadowColor = UIColor(red: 22 / 255, green: 163 / 255, blue: 148 / 255, alpha: 0.22)
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance

        if CommandLine.arguments.contains("--save-contact") {
            AppRouter.shared.selectedTab = .setup
            AppRouter.shared.showContactSheet = true
        } else if CommandLine.arguments.contains("--poster") {
            AppRouter.shared.selectedTab = .setup
        }
    }

    var body: some Scene {
        WindowGroup {
            TabView(selection: $router.selectedTab) {
                ExecutiveCardView(router: router)
                    .tabItem {
                        Label("Executive Card", systemImage: "person.text.rectangle.fill")
                    }
                    .tag(AppRouter.Tab.card)

                SetupToolsView(router: router)
                    .tabItem {
                        Label("Tap & NFC Setup", systemImage: "wave.3.right.circle.fill")
                    }
                    .tag(AppRouter.Tab.setup)
            }
            .tint(Color(UIColor(TemplateTheme().accentBright)))
            .preferredColorScheme(.dark)
            .onOpenURL { url in
                router.handleIncomingURL(url)
            }
            .sheet(isPresented: $router.showQRSheet) {
                QRPresentationSheet()
            }
            .sheet(isPresented: $router.showSafariPreview) {
                SafariSheet(url: Brand.shared.identity.profileURL)
                    .ignoresSafeArea()
            }
            .sheet(isPresented: $router.showContactSheet) {
                NewContactSheet()
            }
        }
    }
}
