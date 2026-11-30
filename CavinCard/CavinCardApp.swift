import SwiftUI

@main
struct CavinCardApp: App {
    /// The brand this build ships as. Flip to `CavinIdentity()` / `CavinTheme()`
    /// to build the original Cavin Specialized Transport card from the same
    /// codebase.
    @StateObject private var router = AppRouter.shared

    init() {
        // Inject the active client brand before any view loads.
        Brand.shared.theme = DivingTheme()
        Brand.shared.identity = JohnHadleyIdentity()

        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(red: 11 / 255, green: 23 / 255, blue: 42 / 255, alpha: 1)
        appearance.shadowColor = UIColor(red: 20 / 255, green: 184 / 255, blue: 166 / 255, alpha: 0.22)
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
            .tint(Color(UIColor(DivingTheme().accentBright)))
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
