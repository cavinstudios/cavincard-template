import SwiftUI

struct SetupToolsView: View {
    @ObservedObject var router: AppRouter
    @StateObject private var nfcWriter = NFCWriterService()

    var body: some View {
        ZStack {
            CavinTheme.backgroundGradient.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("IPHONE TAP & NFC TOOLS")
                            .font(CavinTheme.condensed(12, weight: .bold))
                            .tracking(2.8)
                            .foregroundStyle(CavinTheme.goldBright)

                        Text("TAP-TO-SHARE SETUP")
                            .font(CavinTheme.condensed(34, weight: .heavy))
                            .tracking(0.8)
                            .foregroundStyle(CavinTheme.ivory)

                        Text("Configure native iPhone-to-iPhone proximity tap (AirDrop & NameDrop), Action Button launch, or program a separate blank NFC card/sticker.")
                            .font(.subheadline)
                            .foregroundStyle(CavinTheme.muted)
                    }
                    .padding(.top, 8)

                    // Section 1: iPhone-to-iPhone Tap (AirDrop & NameDrop)
                    sectionCard(
                        badge: "01 · IPHONE TO IPHONE",
                        title: "AirDrop & NameDrop Tap"
                    ) {
                        VStack(alignment: .leading, spacing: 10) {
                            bullet("Enable Settings → General → AirDrop → Bringing Devices Together.")
                            bullet("Save Chris's executive contact below, then open iOS Contacts → select Chris Cavin → Make This My Card for automatic NameDrop.")
                            bullet("To beam the live obsidian-and-gold web card directly to another iPhone, open Live Card in Safari View and hold the tops of both iPhones together.")

                            Button {
                                router.showContactSheet = true
                            } label: {
                                HStack(spacing: 10) {
                                    Image(systemName: "person.crop.circle.badge.plus")
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("SAVE EXECUTIVE CONTACT FOR NAMEDROP")
                                        .font(CavinTheme.condensed(14.5, weight: .bold))
                                        .tracking(1.6)
                                }
                                .foregroundStyle(Color(red: 12 / 255, green: 10 / 255, blue: 7 / 255))
                                .frame(maxWidth: .infinity, minHeight: 50)
                                .background(CavinTheme.brushedGoldGradient)
                                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                            }
                            .buttonStyle(.plain)
                            .padding(.top, 4)
                        }
                    }

                    // Section 2: Action Button / Lock Screen Shortcut
                    sectionCard(
                        badge: "02 · ONE-PRESS LAUNCH",
                        title: "Action Button & Shortcuts"
                    ) {
                        VStack(alignment: .leading, spacing: 10) {
                            bullet("Cavin Card registers native iOS App Shortcuts: \"Open Executive Card\" and \"Show Scan QR\".")
                            bullet("Assign in Settings → Action Button → Shortcut → Cavin Card (or add to your Lock Screen / Control Center) for instant access before tapping phones.")
                        }
                    }

                    // Section 3: Program Blank NFC Card / Phone-Back Sticker
                    sectionCard(
                        badge: "03 · SEPARATE NTAG213 / NTAG215",
                        title: "CoreNFC Blank Tag Writer"
                    ) {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("For zero-prompt NFC tap to both iPhone and Android from your phone, attach a separate thin anti-metal NTAG215 sticker to the back of your phone case (away from wireless charging coils) and program it here.")
                                .font(.footnote)
                                .foregroundStyle(CavinTheme.textSecondary)

                            HStack(alignment: .top, spacing: 10) {
                                Image(systemName: "exclamationmark.shield.fill")
                                    .foregroundStyle(CavinTheme.goldBright)
                                    .font(.system(size: 16))
                                Text("Payment Safety: Never scan, modify, or stick an NFC tag onto a Cash App debit card. Keep payment cards completely separate.")
                                    .font(.caption)
                                    .foregroundStyle(CavinTheme.goldBright)
                            }
                            .padding(10)
                            .background(CavinTheme.gold.opacity(0.08))
                            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .stroke(CavinTheme.goldLine, lineWidth: 1)
                            )

                            Button {
                                nfcWriter.startWritingExecutiveURL()
                            } label: {
                                HStack(spacing: 10) {
                                    Image(systemName: "wave.3.right")
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("WRITE URL TO BLANK NTAG213 / NTAG215")
                                        .font(CavinTheme.condensed(14.5, weight: .bold))
                                        .tracking(1.6)
                                }
                                .foregroundStyle(CavinTheme.ivory)
                                .frame(maxWidth: .infinity, minHeight: 50)
                                .background(CavinTheme.gold.opacity(0.14))
                                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                                        .stroke(CavinTheme.goldLineStrong, lineWidth: 1)
                                )
                            }
                            .buttonStyle(.plain)

                            Link(destination: URL(string: "https://apps.apple.com/us/app/nfc-tools/id1252962749")!) {
                                HStack(spacing: 8) {
                                    Image(systemName: "arrow.up.right.square")
                                        .font(.system(size: 14, weight: .semibold))
                                    Text("OPEN FREE NFC TOOLS IN APP STORE")
                                        .font(CavinTheme.condensed(13.5, weight: .bold))
                                        .tracking(1.5)
                                }
                                .foregroundStyle(CavinTheme.goldBright)
                                .frame(maxWidth: .infinity, minHeight: 44)
                                .background(CavinTheme.surface)
                                .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 9, style: .continuous)
                                        .stroke(CavinTheme.goldLine, lineWidth: 1)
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
        }
    }

    @ViewBuilder
    private var statusBanner: some View {
        switch nfcWriter.state {
        case .idle:
            Text("Writes https://cavinspecializedtransport.com/chris-cavin/ as a single unlocked NDEF URI record and verifies read-back.")
                .font(.caption)
                .foregroundStyle(CavinTheme.muted)
        case .scanning:
            HStack(spacing: 8) {
                ProgressView().tint(CavinTheme.goldBright)
                Text("Hold separate blank NTAG213/215 tag to top of iPhone...")
                    .font(.caption)
                    .foregroundStyle(CavinTheme.goldBright)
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
                .font(CavinTheme.condensed(11, weight: .bold))
                .tracking(2.4)
                .foregroundStyle(CavinTheme.goldBright)

            Text(title)
                .font(CavinTheme.condensed(22, weight: .bold))
                .tracking(0.8)
                .foregroundStyle(CavinTheme.ivory)

            content()
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(CavinTheme.inkElevated)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(CavinTheme.goldLine, lineWidth: 1)
        )
    }

    private func bullet(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 9) {
            Rectangle()
                .fill(CavinTheme.gold)
                .frame(width: 5, height: 5)
                .rotationEffect(.degrees(45))
                .padding(.top, 6)
            Text(text)
                .font(.footnote)
                .foregroundStyle(CavinTheme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
