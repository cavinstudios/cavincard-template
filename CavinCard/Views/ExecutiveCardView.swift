import SwiftUI

struct ExecutiveCardView: View {
    @Environment(\.openURL) private var openURL
    @ObservedObject var router: AppRouter
    @State private var copiedLink = false

    var body: some View {
        ZStack {
            CavinTheme.backgroundGradient.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    cardShell
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .padding(.bottom, 96)
            }
        }
    }

    private var cardShell: some View {
        VStack(alignment: .leading, spacing: 0) {
            Rectangle()
                .fill(CavinTheme.topEdgeGradient)
                .frame(height: 3)

            // Brand header
            HStack(spacing: 12) {
                Image("CavinEmblem")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 30)
                    .shadow(color: .black.opacity(0.7), radius: 6, y: 2)
                    .accessibilityLabel("Cavin Specialized Transport emblem")

                VStack(alignment: .leading, spacing: 2) {
                    Text(ExecutiveIdentity.displayCompany)
                        .font(CavinTheme.condensed(13.5, weight: .bold))
                        .tracking(1.2)
                        .foregroundStyle(CavinTheme.ivory)
                        .lineLimit(1)
                        .minimumScaleFactor(0.82)
                    Text(ExecutiveIdentity.displayTagline)
                        .font(CavinTheme.condensed(11, weight: .semibold))
                        .tracking(1.8)
                        .foregroundStyle(CavinTheme.goldBright)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                }

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 15)
            .background(CavinTheme.gold.opacity(0.05))
            .overlay(alignment: .bottom) {
                Rectangle().fill(CavinTheme.goldLine.opacity(0.65)).frame(height: 1)
            }

            VStack(alignment: .leading, spacing: 0) {
                // Executive Identity
                HStack(spacing: 10) {
                    Rectangle()
                        .fill(CavinTheme.brushedGoldGradient)
                        .frame(width: 24, height: 1.5)
                    Text("EXECUTIVE DIGITAL CARD")
                        .font(CavinTheme.condensed(11.5, weight: .bold))
                        .tracking(2.8)
                        .foregroundStyle(CavinTheme.goldBright)
                }

                Text(ExecutiveIdentity.displayName)
                    .font(CavinTheme.condensed(48, weight: .heavy))
                    .tracking(0.8)
                    .foregroundStyle(CavinTheme.ivory)
                    .padding(.top, 8)

                Text(ExecutiveIdentity.displayTitle)
                    .font(CavinTheme.condensed(15, weight: .bold))
                    .tracking(3.0)
                    .foregroundStyle(CavinTheme.goldBright)
                    .padding(.top, 2)

                Text(ExecutiveIdentity.displayCompany)
                    .font(CavinTheme.condensed(14.5, weight: .semibold))
                    .tracking(1.8)
                    .foregroundStyle(CavinTheme.textSecondary)
                    .padding(.top, 3)

                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [CavinTheme.goldLineStrong, CavinTheme.goldLine, CavinTheme.gold.opacity(0.04)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 1)
                    .padding(.vertical, 18)

                // Primary Share & Tap Actions
                VStack(spacing: 10) {
                    Button {
                        openURL(ExecutiveIdentity.profileURL)
                    } label: {
                        actionRowContent(
                            icon: "iphone.radiowaves.left.and.right",
                            title: "TAP-BEAM LIVE CARD (SAFARI)",
                            detail: "Opens in Safari — touch iPhones to beam our card",
                            trailingIcon: "arrow.up.right",
                            style: .primaryGold
                        )
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Open live executive card in Safari for iPhone-to-iPhone AirDrop tap")

                    Button {
                        router.showQRSheet = true
                    } label: {
                        actionRowContent(
                            icon: "qrcode",
                            title: "SHOW SCAN QR CODE",
                            detail: "Auto-bright QR for Android & iPhone",
                            trailingIcon: "viewfinder",
                            style: .goldFramed
                        )
                    }
                    .buttonStyle(.plain)

                    ShareLink(
                        item: ExecutiveIdentity.profileURL,
                        subject: Text("\(ExecutiveIdentity.fullName) — \(ExecutiveIdentity.company)"),
                        message: Text("Connect with \(ExecutiveIdentity.fullName), \(ExecutiveIdentity.title) of \(ExecutiveIdentity.company).")
                    ) {
                        actionRowContent(
                            icon: "square.and.arrow.up",
                            title: "AIRDROP / MESSAGE CARD LINK",
                            detail: "Send interactive obsidian-gold card directly",
                            trailingIcon: "chevron.right",
                            style: .obsidian
                        )
                    }

                    Button {
                        UIPasteboard.general.url = ExecutiveIdentity.profileURL
                        withAnimation(.easeInOut(duration: 0.2)) { copiedLink = true }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                            withAnimation(.easeInOut(duration: 0.2)) { copiedLink = false }
                        }
                    } label: {
                        actionRowContent(
                            icon: copiedLink ? "checkmark" : "link",
                            title: copiedLink ? "LINK COPIED" : "COPY CARD LINK",
                            detail: copiedLink ? "Ready to paste in Messages or Mail" : "Copy direct HTTPS profile link",
                            trailingIcon: copiedLink ? "checkmark.circle.fill" : "doc.on.doc",
                            style: .obsidian
                        )
                    }
                    .buttonStyle(.plain)
                }

                // Direct Executive Details Strip
                VStack(alignment: .leading, spacing: 10) {
                    Text("DIRECT CONTACT")
                        .font(CavinTheme.condensed(12.5, weight: .bold))
                        .tracking(2.6)
                        .foregroundStyle(CavinTheme.goldBright)

                    HStack(spacing: 10) {
                        Link(destination: ExecutiveIdentity.phoneURL) {
                            compactPill(icon: "phone.fill", text: ExecutiveIdentity.phoneDisplay)
                        }
                        Link(destination: ExecutiveIdentity.emailURL) {
                            compactPill(icon: "envelope.fill", text: "Email")
                        }
                    }

                    Text(ExecutiveIdentity.email)
                        .font(.footnote)
                        .foregroundStyle(CavinTheme.muted)
                }
                .padding(.top, 20)
                .overlay(alignment: .top) {
                    Rectangle().fill(CavinTheme.goldLine.opacity(0.5)).frame(height: 1).padding(.top, 10)
                }
                .padding(.top, 10)

                // Capabilities & Affiliation
                VStack(alignment: .leading, spacing: 12) {
                    Text("SPECIALIZED TRANSPORTATION")
                        .font(CavinTheme.condensed(12.5, weight: .bold))
                        .tracking(2.6)
                        .foregroundStyle(CavinTheme.goldBright)

                    LazyVGrid(columns: [GridItem(.flexible(), alignment: .leading), GridItem(.flexible(), alignment: .leading)], spacing: 8) {
                        ForEach(ExecutiveIdentity.capabilities, id: \.self) { cap in
                            HStack(alignment: .center, spacing: 8) {
                                Rectangle()
                                    .fill(CavinTheme.gold)
                                    .frame(width: 5, height: 5)
                                    .rotationEffect(.degrees(45))
                                Text(cap)
                                    .font(.footnote)
                                    .foregroundStyle(CavinTheme.ivory)
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 3) {
                        Text("OPERATING COVERAGE")
                            .font(CavinTheme.condensed(11, weight: .bold))
                            .tracking(2.4)
                            .foregroundStyle(CavinTheme.goldBright)
                        Text(ExecutiveIdentity.coverage)
                            .font(.footnote)
                            .foregroundStyle(CavinTheme.textSecondary)
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white.opacity(0.025))
                    .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 9, style: .continuous)
                            .stroke(CavinTheme.goldLine, lineWidth: 1)
                    )

                    HStack(spacing: 0) {
                        Rectangle()
                            .fill(CavinTheme.gold)
                            .frame(width: 2)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(ExecutiveIdentity.affiliationKicker)
                                .font(CavinTheme.condensed(10.5, weight: .semibold))
                                .tracking(2.4)
                                .foregroundStyle(CavinTheme.muted)
                            Text(ExecutiveIdentity.affiliationName)
                                .font(CavinTheme.condensed(14, weight: .bold))
                                .tracking(1.4)
                                .foregroundStyle(CavinTheme.ivory)
                        }
                        .padding(.leading, 12)
                        .padding(.vertical, 8)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        LinearGradient(
                            colors: [CavinTheme.gold.opacity(0.08), .clear],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                }
                .padding(.top, 22)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 22)

            // Footer
            HStack {
                Text(ExecutiveIdentity.displayCompany)
                    .font(CavinTheme.condensed(11, weight: .bold))
                    .tracking(1.8)
                    .foregroundStyle(CavinTheme.textSecondary)
                Spacer()
                Link("cavinspecializedtransport.com", destination: ExecutiveIdentity.websiteURL)
                    .font(CavinTheme.condensed(11.5, weight: .bold))
                    .tracking(1.4)
                    .foregroundStyle(CavinTheme.goldBright)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
            .background(Color.black.opacity(0.35))
            .overlay(alignment: .top) {
                Rectangle().fill(CavinTheme.subtleLine).frame(height: 1)
            }
        }
        .background(
            LinearGradient(
                colors: [CavinTheme.inkElevated, CavinTheme.ink],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(CavinTheme.goldLine, lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.6), radius: 24, y: 12)
    }

    private enum ActionStyle {
        case primaryGold
        case goldFramed
        case obsidian
    }

    @ViewBuilder
    private func actionRowContent(
        icon: String,
        title: String,
        detail: String,
        trailingIcon: String,
        style: ActionStyle
    ) -> some View {
        let isPrimary = style == .primaryGold
        let darkInk = Color(red: 12 / 255, green: 10 / 255, blue: 7 / 255)

        HStack(spacing: 13) {
            ZStack {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(isPrimary ? darkInk.opacity(0.12) : CavinTheme.gold.opacity(0.09))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(isPrimary ? darkInk.opacity(0.22) : CavinTheme.goldLine, lineWidth: 1)
                    )
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(isPrimary ? darkInk : CavinTheme.goldBright)
            }
            .frame(width: 38, height: 38)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(CavinTheme.condensed(15.5, weight: .bold))
                    .tracking(1.4)
                    .foregroundStyle(isPrimary ? darkInk : CavinTheme.ivory)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(isPrimary ? darkInk.opacity(0.82) : (style == .goldFramed ? CavinTheme.goldBright : CavinTheme.muted))
                    .lineLimit(1)
                    .minimumScaleFactor(0.82)
            }

            Spacer(minLength: 4)

            Image(systemName: trailingIcon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(isPrimary ? darkInk : CavinTheme.gold)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, minHeight: 62)
        .background {
            switch style {
            case .primaryGold:
                CavinTheme.brushedGoldGradient
            case .goldFramed:
                LinearGradient(
                    colors: [CavinTheme.gold.opacity(0.14), CavinTheme.gold.opacity(0.06)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            case .obsidian:
                CavinTheme.surface
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 11, style: .continuous)
                .stroke(
                    isPrimary ? CavinTheme.goldPale.opacity(0.45) : (style == .goldFramed ? CavinTheme.goldLineStrong : CavinTheme.subtleLine),
                    lineWidth: 1
                )
        )
    }

    private func compactPill(icon: String, text: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(CavinTheme.goldBright)
            Text(text)
                .font(CavinTheme.condensed(14.5, weight: .bold))
                .tracking(1.2)
                .foregroundStyle(CavinTheme.ivory)
        }
        .padding(.horizontal, 14)
        .frame(maxWidth: .infinity, minHeight: 44)
        .background(CavinTheme.surface)
        .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 9, style: .continuous)
                .stroke(CavinTheme.subtleLine, lineWidth: 1)
        )
    }
}
