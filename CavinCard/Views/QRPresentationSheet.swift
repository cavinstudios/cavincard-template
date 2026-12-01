import SwiftUI

struct QRPresentationSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var brightness = BrightnessManager()
    @State private var qrImage: UIImage?

    private var theme: any CardTheme { Brand.shared.theme }
    private var identity: any ClientIdentity { Brand.shared.identity }

    var body: some View {
        NavigationStack {
            ZStack {
                theme.backgroundGradient.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 22) {
                        VStack(spacing: 6) {
                            Text(identity.displayCompany)
                                .font(theme.condensed(13, weight: .bold))
                                .tracking(2.6)
                                .foregroundStyle(theme.muted)

                            Text(identity.displayName)
                                .font(theme.condensed(40, weight: .heavy))
                                .tracking(1.0)
                                .foregroundStyle(theme.ivory)

                            Text(identity.displayTitle)
                                .font(theme.condensed(14, weight: .bold))
                                .tracking(3.0)
                                .foregroundStyle(theme.accentBright)
                        }
                        .padding(.top, 8)

                        if let qrImage {
                            VStack(spacing: 12) {
                                Image(uiImage: qrImage)
                                    .interpolation(.none)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(maxWidth: 268, maxHeight: 268)
                                    .padding(18)
                                    .background(Color.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .stroke(theme.accent, lineWidth: 2)
                                    )
                                    .shadow(color: .black.opacity(0.55), radius: 22, y: 12)
                                    .accessibilityLabel("QR code linking to \(identity.fullName) contact card")

                                Text("Point any iPhone or Android camera to open")
                                    .font(.subheadline)
                                    .foregroundStyle(theme.textSecondary)

                                Text(identity.profileURLString)
                                    .font(.footnote.monospaced())
                                    .foregroundStyle(theme.accentBright)
                            }
                        }

                        ShareLink(
                            item: identity.profileURL,
                            subject: Text("\(identity.fullName) — \(identity.company)"),
                            message: Text("Digital contact card for \(identity.fullName), \(identity.title) of \(identity.company).")
                        ) {
                            HStack(spacing: 10) {
                                Image(systemName: "square.and.arrow.up")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("AIRDROP / SHARE LINK")
                                    .font(theme.condensed(16, weight: .bold))
                                    .tracking(2.0)
                            }
                            .foregroundStyle(theme.ink)
                            .frame(maxWidth: .infinity, minHeight: 54)
                            .background(theme.brushedAccentGradient)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                        .padding(.top, 4)

                        Text("Screen brightness boosted automatically for fast scanning.")
                            .font(.caption)
                            .foregroundStyle(theme.muted)
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 28)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .font(theme.condensed(16, weight: .bold))
                        .foregroundStyle(theme.accentBright)
                }
            }
        }
        .preferredColorScheme(.dark)
        .onAppear {
            brightness.boostForScanning()
            qrImage = QRCodeGenerator.makeQRCodeImage(
                for: identity.profileURLString,
                dimension: 720,
                darkColor: theme.ink,
                lightColor: theme.ivory
            )
        }
        .onDisappear { brightness.restore() }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .active {
                brightness.boostForScanning()
            } else {
                brightness.restore()
            }
        }
    }
}
