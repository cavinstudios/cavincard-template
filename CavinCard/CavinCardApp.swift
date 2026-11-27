import SwiftUI

@main
struct CavinCardApp: App {
    @StateObject private var router = AppRouter.shared

    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(red: 8 / 255, green: 10 / 255, blue: 14 / 255, alpha: 1)
        appearance.shadowColor = UIColor(red: 212 / 255, green: 178 / 255, blue: 114 / 255, alpha: 0.22)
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
            .tint(CavinTheme.goldBright)
            .preferredColorScheme(.dark)
            .onOpenURL { url in
                router.handleIncomingURL(url)
            }
            .sheet(isPresented: $router.showQRSheet) {
                QRPresentationSheet()
            }
            .sheet(isPresented: $router.showSafariPreview) {
                SafariSheet(url: ExecutiveIdentity.profileURL)
                    .ignoresSafeArea()
            }
            .sheet(isPresented: $router.showContactSheet) {
                NewContactSheet()
            }
        }
    }
}
