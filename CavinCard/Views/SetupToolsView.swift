import SwiftUI
import ContactsUI

struct SetupToolsView: View {
    @ObservedObject var router: AppRouter
    @StateObject private var nfcWriter = NFCWriterService()
    @State private var posterImage: UIImage?

    private var theme: any CardTheme { Brand.shared.theme }
    private var identity: any ClientIdentity { Brand.shared.identity }

    var body: some View {
        ZStack {
            theme.backgroundGradient.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("IPHONE TAP & NFC TOOLS")
                            .font(theme.condensed(12, weight: .bold))
                            .tracking(2.8)
                            .foregroundStyle(theme.accentBright)

                        Text("TAP-TO-SHARE SETUP")
                            .font(theme.condensed(34, weight: .heavy))
                            .tracking(0.8)
                            .foregroundStyle(theme.ivory)

                        Text("Configure native iPhone-to-iPhone proximity tap (AirDrop & NameDrop), Action Button launch, or program a separate blank NFC card/sticker.")
                            .font(.subheadline)
                            .foregroundStyle(theme.muted)
                    }
                    .padding(.top, 8)

                    // Section 1: Custom Contact Poster (Upgrades NameDrop Visuals)
                    sectionCard(
                        badge: "01 · CUSTOM NAMEDROP VISUAL",
                        title: "Custom Contact Poster"
                    ) {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Replace Apple's default gray NameDrop screen with a custom \(identity.company) contact poster:")
                                .font(.footnote)
                                .foregroundStyle(theme.textSecondary)

                            HStack(spacing: 14) {
                                if let posterImage {
                                    Image(uiImage: posterImage)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 82)
                                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                .stroke(theme.accentLineStrong, lineWidth: 1)
                                        )
                                } else {
                                    BrandContactPosterView()
                                        .frame(width: 82, height: 82)
                                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                .stroke(theme.accentLineStrong, lineWidth: 1)
                                        )
                                }

                                VStack(alignment: .leading, spacing: 6) {
                                    bullet("Tap Save Poster below → tap Save Image.")
                                    bullet("Open Contacts → My Card → Contact Photo & Poster → Edit → Photos → pick this poster.")
                                    bullet("When two iPhones tap on NameDrop, our full card fills their screen.")
                                }
                            }

                            if let posterImage {
                                ShareLink(
                                    item: Image(uiImage: posterImage),
                                    preview: SharePreview(
                                        "\(identity.fullName) — \(identity.company) Contact Poster",
                                        image: Image(uiImage: posterImage)
                                    )
                                ) {
                                    posterSaveButton
                                }
                            } else {
                                posterSaveButton
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                                            .stroke(theme.subtleLine, lineWidth: 1)
                                            .opacity(0.4)
                                    )
                                    .disabled(true)
                            }
                        }
                    }

                    // Section 2: iPhone-to-iPhone Tap
                    sectionCard(
                        badge: "02 · IPHONE TO IPHONE TAP",
                        title: "Beam Live Card vs. NameDrop"
                    ) {
                        VStack(alignment: .leading, spacing: 10) {
                            bullet("To open OUR interactive web card directly on their iPhone: tap 'Tap-Beam Live Card (Safari)' on tab 1, then hold the tops of both iPhones together (triggers AirDrop URL beam instead of default NameDrop).")
                            bullet("Enable Settings → General → AirDrop → Bringing Devices Together.")
                            bullet("Save \(identity.firstName)'s verified contact below and set it as My Card in Contacts so Lock Screen NameDrop carries our custom poster + clickable card URL.")

                            Button {
                                router.showContactSheet = true
                            } label: {
                                HStack(spacing: 10) {
                                    Image(systemName: "person.crop.circle.badge.plus")
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("SAVE EXECUTIVE CONTACT FOR NAMEDROP")
                                        .font(theme.condensed(14.5, weight: .bold))
                                        .tracking(1.5)
                                        .lineLimit(1)
                                        .minimumScaleFactor(0.85)
                                }
                                .foregroundStyle(theme.ivory)
                                .frame(maxWidth: .infinity, minHeight: 50)
                                .background(theme.accent.opacity(0.14))
                                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                                        .stroke(theme.accentLineStrong, lineWidth: 1)
                                )
                            }
                            .buttonStyle(.plain)
                            .padding(.top, 4)
                        }
                    }

                    // Section 3: Action Button / Lock Screen Shortcut
                    sectionCard(
                        badge: "03 · ONE-PRESS LAUNCH",
                        title: "Action Button & Shortcuts"
                    ) {
                        VStack(alignment: .leading, spacing: 10) {
                            bullet("\(Bundle.main.displayName ?? "The app") registers native iOS App Shortcuts: \"Tap-Beam Live Card\" (opens Safari ready to tap), \"Open \(identity.fullName) Card\", and \"Show Scan QR\".")
                            bullet("Assign in Settings → Action Button → Shortcut → \(Bundle.main.displayName ?? "the app") so one button press opens our live card ready for an instant phone-to-phone tap.")
                        }
                    }

                    // Section 4: Program Blank NFC Card / Phone-Back Sticker
                    sectionCard(
                        badge: "04 · UNIVERSAL IPHONE & ANDROID TAP",
                        title: "Blank NTAG215 Sticker / Card"
                    ) {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("For zero-prompt NFC tap to both iPhone and Android from your phone, attach a separate thin anti-metal NTAG215 sticker to the back of your phone case (away from wireless charging coils) and program it here.")
                                .font(.footnote)
                                .foregroundStyle(theme.textSecondary)

                            HStack(alignment: .top, spacing: 10) {
                                Image(systemName: "exclamationmark.shield.fill")
                                    .foregroundStyle(theme.accentBright)
                                    .font(.system(size: 16))
                                Text("Payment Safety: Never scan, modify, or stick an NFC tag onto a Cash App debit card. Keep payment cards completely separate.")
                                    .font(.caption)
                                    .foregroundStyle(theme.accentBright)
                            }
                            .padding(10)
                            .background(theme.accent.opacity(0.08))
                            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .stroke(theme.accentLine, lineWidth: 1)
                            )

                            Button {
                                nfcWriter.startWritingExecutiveURL()
                            } label: {
                                HStack(spacing: 10) {
                                    Image(systemName: "wave.3.right")
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("WRITE URL TO BLANK NTAG213 / NTAG215")
                                        .font(theme.condensed(14.5, weight: .bold))
                                        .tracking(1.6)
                                }
                                .foregroundStyle(theme.ivory)
                                .frame(maxWidth: .infinity, minHeight: 50)
                                .background(theme.accent.opacity(0.14))
                                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                                        .stroke(theme.accentLineStrong, lineWidth: 1)
                                )
                            }
                            .buttonStyle(.plain)

                            Link(destination: URL(string: "https://apps.apple.com/us/app/nfc-tools/id1252962749")!) {
                                HStack(spacing: 8) {
                                    Image(systemName: "arrow.up.right.square")
                                        .font(.system(size: 14, weight: .semibold))
                                    Text("OPEN FREE NFC TOOLS IN APP STORE")
                                        .font(theme.condensed(13.5, weight: .bold))
                                        .tracking(1.5)
                                }
                                .foregroundStyle(theme.accentBright)
                                .frame(maxWidth: .infinity, minHeight: 44)
                                .background(theme.surface)
                                .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 9, style: .continuous)
                                        .stroke(theme.accentLine, lineWidth: 1)
                                )
                            }

                            statusBanner
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 32)
            }
        }
        .onChange(of: router.triggerNFCWrite) { _, shouldTrigger in
            if shouldTrigger {
                router.triggerNFCWrite = false
                nfcWriter.startWritingExecutiveURL()
            }
        }
        .onAppear {
            if router.triggerNFCWrite {
                router.triggerNFCWrite = false
                nfcWriter.startWritingExecutiveURL()
            }
            renderPoster()
        }
    }

    private var posterSaveButton: some View {
        HStack(spacing: 10) {
            Image(systemName: "photo.badge.arrow.down")
                .font(.system(size: 16, weight: .semibold))
            Text("SAVE CUSTOM CONTACT POSTER TO PHOTOS")
                .font(theme.condensed(14.5, weight: .bold))
                .tracking(1.5)
                .lineLimit(1)
                .minimumScaleFactor(0.85)
        }
        .foregroundStyle(theme.ink)
        .frame(maxWidth: .infinity, minHeight: 50)
        .background(theme.brushedAccentGradient)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }

    @State private var hasRenderedPoster = false

    private func renderPoster() {
        guard !hasRenderedPoster else { return }
        let renderer = ImageRenderer(content: BrandContactPosterView())
        renderer.scale = UIScreen.main.scale
        posterImage = renderer.uiImage
        hasRenderedPoster = true
    }

    @ViewBuilder
    private var statusBanner: some View {
        switch nfcWriter.state {
        case .idle:
            Text("Writes \(identity.profileURLString) as a single unlocked NDEF URI record and verifies read-back.")
                .font(.caption)
                .foregroundStyle(theme.muted)
        case .scanning:
            HStack(spacing: 8) {
                ProgressView().tint(theme.accentBright)
                Text("Hold separate blank NTAG213/215 tag to top of iPhone...")
                    .font(.caption)
                    .foregroundStyle(theme.accentBright)
            }
        case .success(let message):
            Label(message, systemImage: "checkmark.seal.fill")
                .font(.caption)
                .foregroundStyle(Color.green)
        case .error(let message):
            Label(message, systemImage: "exclamationmark.triangle.fill")
                .font(.caption)
                .foregroundStyle(Color.orange)
        }
    }

    private func sectionCard<Content: View>(
        badge: String,
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(badge)
                .font(theme.condensed(11, weight: .bold))
                .tracking(2.4)
                .foregroundStyle(theme.accentBright)

            Text(title)
                .font(theme.condensed(22, weight: .bold))
                .tracking(0.8)
                .foregroundStyle(theme.ivory)

            content()
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(theme.inkElevated)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(theme.accentLine, lineWidth: 1)
        )
    }

    private func bullet(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 9) {
            Rectangle()
                .fill(theme.accent)
                .frame(width: 5, height: 5)
                .rotationEffect(.degrees(45))
                .padding(.top, 6)
            Text(text)
                .font(.footnote)
                .foregroundStyle(theme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

// MARK: - Bundle display name helper

extension Bundle {
    var displayName: String? {
        object(forInfoDictionaryKey: "CFBundleDisplayName") as? String
            ?? object(forInfoDictionaryKey: "CFBundleName") as? String
    }
}
