import SwiftUI

struct QRPresentationSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var brightness = BrightnessManager()

    private let qrImage = QRCodeGenerator.makeQRCodeImage(for: ExecutiveIdentity.profileURLString, dimension: 720)

    var body: some View {
        NavigationStack {
            ZStack {
                CavinTheme.backgroundGradient.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 22) {
                        VStack(spacing: 6) {
                            Text(ExecutiveIdentity.displayCompany)
                                .font(CavinTheme.condensed(13, weight: .bold))
                                .tracking(2.6)
                                .foregroundStyle(CavinTheme.muted)

                            Text(ExecutiveIdentity.displayName)
                                .font(CavinTheme.condensed(40, weight: .heavy))
                                .tracking(1.0)
                                .foregroundStyle(CavinTheme.ivory)

                            Text(ExecutiveIdentity.displayTitle)
                                .font(CavinTheme.condensed(14, weight: .bold))
                                .tracking(3.0)
                                .foregroundStyle(CavinTheme.goldBright)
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
                                    .background(Color(red: 247 / 255, green: 245 / 255, blue: 240 / 255))
                                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                                            .stroke(CavinTheme.gold, lineWidth: 2)
                                    )
                                    .shadow(color: .black.opacity(0.55), radius: 22, y: 12)
                                    .accessibilityLabel("QR code linking to Chris Cavin executive contact card")

                                Text("Point any iPhone or Android camera to open")
                                    .font(.subheadline)
                                    .foregroundStyle(CavinTheme.textSecondary)

                                Text("cavinspecializedtransport.com/chris-cavin/")
                                    .font(.footnote.monospaced())
                                    .foregroundStyle(CavinTheme.goldBright)
                            }
                        }

                        ShareLink(
                            item: ExecutiveIdentity.profileURL,
                            subject: Text("\(ExecutiveIdentity.fullName) — \(ExecutiveIdentity.company)"),
                            message: Text("Executive digital contact card for \(ExecutiveIdentity.fullName), \(ExecutiveIdentity.title) of \(ExecutiveIdentity.company).")
                        ) {
                            HStack(spacing: 10) {
                                Image(systemName: "square.and.arrow.up")
                                    .font(.system(size: 18, weight: .semibold))
                                Text("AIRDROP / SHARE LINK")
                                    .font(CavinTheme.condensed(16, weight: .bold))
                                    .tracking(2.0)
                            }
                            .foregroundStyle(Color(red: 12 / 255, green: 10 / 255, blue: 7 / 255))
                            .frame(maxWidth: .infinity, minHeight: 54)
                            .background(CavinTheme.brushedGoldGradient)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                        .padding(.top, 4)

                        Text("Screen brightness boosted automatically for fast scanning.")
                            .font(.caption)
                            .foregroundStyle(CavinTheme.muted)
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 28)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .font(CavinTheme.condensed(16, weight: .bold))
                        .foregroundStyle(CavinTheme.goldBright)
                }
            }
        }
        .preferredColorScheme(.dark)
        .onAppear { brightness.boostForScanning() }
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
