import SwiftUI

struct ExecutiveCardView: View {
    @Environment(\.openURL) private var openURL
    @ObservedObject var router: AppRouter
    @State private var copiedLink = false

    private var theme: any CardTheme { Brand.shared.theme }
    private var identity: any ClientIdentity { Brand.shared.identity }

    var body: some View {
        ZStack {
            theme.backgroundGradient.ignoresSafeArea()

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
                .fill(theme.topEdgeGradient)
                .frame(height: 3)

            // Brand header
            HStack(spacing: 12) {
                BrandEmblemView()
                    .accessibilityLabel("\(identity.displayCompany) emblem")

                VStack(alignment: .leading, spacing: 2) {
                    Text(identity.displayCompany)
                        .font(theme.condensed(13.5, weight: .bold))
                        .tracking(1.2)
                        .foregroundStyle(theme.ivory)
                        .lineLimit(1)
                        .minimumScaleFactor(0.82)
                    Text(identity.displayTagline)
                        .font(theme.condensed(11, weight: .semibold))
                        .tracking(1.8)
                        .foregroundStyle(theme.accentBright)
                        .lineLimit(1)
                        .minimumScaleFactor(0.85)
                }

                Spacer(minLength: 0)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 15)
            .background(theme.accent.opacity(0.05))
            .overlay(alignment: .bottom) {
                Rectangle().fill(theme.accentLine.opacity(0.65)).frame(height: 1)
            }

            VStack(alignment: .leading, spacing: 0) {
                // Client Identity
                HStack(spacing: 10) {
                    Rectangle()
                        .fill(theme.brushedAccentGradient)
                        .frame(width: 24, height: 1.5)
                    Text("DIGITAL BUSINESS CARD")
                        .font(theme.condensed(11.5, weight: .bold))
                        .tracking(2.8)
                        .foregroundStyle(theme.accentBright)
                }

                Text(identity.displayName)
                    .font(theme.condensed(48, weight: .heavy))
                    .tracking(0.8)
                    .foregroundStyle(theme.ivory)
                    .padding(.top, 8)

                Text(identity.displayTitle)
                    .font(theme.condensed(15, weight: .bold))
                    .tracking(3.0)
                    .foregroundStyle(theme.accentBright)
                    .padding(.top, 2)

                Text(identity.displayCompany)
                    .font(theme.condensed(14.5, weight: .semibold))
                    .tracking(1.8)
                    .foregroundStyle(theme.textSecondary)
                    .padding(.top, 3)

                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [theme.accentLineStrong, theme.accentLine, theme.accent.opacity(0.04)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 1)
                    .padding(.vertical, 18)

                // Primary Share & Tap Actions
                VStack(spacing: 10) {
                    Button {
                        openURL(identity.profileURL)
                    } label: {
                        actionRowContent(
                            icon: "iphone.radiowaves.left.and.right",
                            title: "TAP-BEAM LIVE CARD (SAFARI)",
                            detail: "Opens in Safari — touch iPhones to beam our card",
                            trailingIcon: "arrow.up.right",
                            style: .primaryAccent
                        )
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Open live business card in Safari for iPhone-to-iPhone AirDrop tap")

                    Button {
                        router.showQRSheet = true
                    } label: {
                        actionRowContent(
                            icon: "qrcode",
                            title: "SHOW SCAN QR CODE",
                            detail: "Auto-bright QR for Android & iPhone",
                            trailingIcon: "viewfinder",
                            style: .accentFramed
                        )
                    }
                    .buttonStyle(.plain)

                    ShareLink(
                        item: identity.profileURL,
                        subject: Text("\(identity.fullName) — \(identity.company)"),
                        message: Text("Connect with \(identity.fullName), \(identity.title) of \(identity.company).")
                    ) {
                        actionRowContent(
                            icon: "square.and.arrow.up",
                            title: "AIRDROP / MESSAGE CARD LINK",
                            detail: "Send interactive card directly",
                            trailingIcon: "chevron.right",
                            style: .obsidian
                        )
                    }

                    Button {
                        UIPasteboard.general.url = identity.profileURL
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

                // Direct Client Details Strip
                VStack(alignment: .leading, spacing: 10) {
                    Text("DIRECT CONTACT")
                        .font(theme.condensed(12.5, weight: .bold))
                        .tracking(2.6)
                        .foregroundStyle(theme.accentBright)

                    HStack(spacing: 10) {
                        Link(destination: identity.phoneURL) {
                            compactPill(icon: "phone.fill", text: identity.phoneDisplay)
                        }
                        Link(destination: identity.emailURL) {
                            compactPill(icon: "envelope.fill", text: "Email")
                        }
                    }

                    Text(identity.email)
                        .font(.footnote)
                        .foregroundStyle(theme.muted)
                }
                .padding(.top, 20)
                .overlay(alignment: .top) {
                    Rectangle().fill(theme.accentLine.opacity(0.5)).frame(height: 1).padding(.top, 10)
                }
                .padding(.top, 10)

                // Capabilities & Coverage
                VStack(alignment: .leading, spacing: 12) {
                    Text("SERVICES")
                        .font(theme.condensed(12.5, weight: .bold))
                        .tracking(2.6)
                        .foregroundStyle(theme.accentBright)

                    LazyVGrid(columns: [GridItem(.flexible(), alignment: .leading), GridItem(.flexible(), alignment: .leading)], spacing: 8) {
                        ForEach(identity.capabilities, id: \.self) { cap in
                            HStack(alignment: .center, spacing: 8) {
                                Rectangle()
                                    .fill(theme.accent)
                                    .frame(width: 5, height: 5)
                                    .rotationEffect(.degrees(45))
                                Text(cap)
                                    .font(.footnote)
                                    .foregroundStyle(theme.ivory)
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 3) {
                        Text("SERVICE AREA")
                            .font(theme.condensed(11, weight: .bold))
                            .tracking(2.4)
                            .foregroundStyle(theme.accentBright)
                        Text(identity.coverage)
                            .font(.footnote)
                            .foregroundStyle(theme.textSecondary)
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white.opacity(0.025))
                    .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 9, style: .continuous)
                            .stroke(theme.accentLine, lineWidth: 1)
                    )

                    if let kicker = identity.affiliationKicker, let name = identity.affiliationName {
                        HStack(spacing: 0) {
                            Rectangle()
                                .fill(theme.accent)
                                .frame(width: 2)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(kicker)
                                    .font(theme.condensed(10.5, weight: .semibold))
                                    .tracking(2.4)
                                    .foregroundStyle(theme.muted)
                                Text(name)
                                    .font(theme.condensed(14, weight: .bold))
                                    .tracking(1.4)
                                    .foregroundStyle(theme.ivory)
                            }
                            .padding(.leading, 12)
                            .padding(.vertical, 8)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            LinearGradient(
                                colors: [theme.accent.opacity(0.08), .clear],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                    }
                }
                .padding(.top, 22)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 22)

            // Footer
            HStack {
                Text(identity.displayCompany)
                    .font(theme.condensed(11, weight: .bold))
                    .tracking(1.8)
                    .foregroundStyle(theme.textSecondary)
                Spacer()
                Link(identity.websiteURLString, destination: identity.websiteURL)
                    .font(theme.condensed(11.5, weight: .bold))
                    .tracking(1.4)
                    .foregroundStyle(theme.accentBright)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
            .background(Color.black.opacity(0.35))
            .overlay(alignment: .top) {
                Rectangle().fill(theme.subtleLine).frame(height: 1)
            }
        }
        .background(
            LinearGradient(
                colors: [theme.inkElevated, theme.ink],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(theme.accentLine, lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.6), radius: 24, y: 12)
    }

    private enum ActionStyle {
        case primaryAccent
        case accentFramed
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
        let isPrimary = style == .primaryAccent
        let darkInk = Color(red: 12 / 255, green: 10 / 255, blue: 7 / 255)

        HStack(spacing: 13) {
            ZStack {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(isPrimary ? darkInk.opacity(0.12) : theme.accent.opacity(0.09))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(isPrimary ? darkInk.opacity(0.22) : theme.accentLine, lineWidth: 1)
                    )
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(isPrimary ? darkInk : theme.accentBright)
            }
            .frame(width: 38, height: 38)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(theme.condensed(15.5, weight: .bold))
                    .tracking(1.4)
                    .foregroundStyle(isPrimary ? darkInk : theme.ivory)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(isPrimary ? darkInk.opacity(0.82) : (style == .accentFramed ? theme.accentBright : theme.muted))
                    .lineLimit(1)
                    .minimumScaleFactor(0.82)
            }

            Spacer(minLength: 4)

            Image(systemName: trailingIcon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(isPrimary ? darkInk : theme.accent)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, minHeight: 62)
        .background {
            switch style {
            case .primaryAccent:
                theme.brushedAccentGradient
            case .accentFramed:
                LinearGradient(
                    colors: [theme.accent.opacity(0.14), theme.accent.opacity(0.06)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            case .obsidian:
                theme.surface
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 11, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 11, style: .continuous)
                .stroke(
                    isPrimary ? theme.accentPale.opacity(0.45) : (style == .accentFramed ? theme.accentLineStrong : theme.subtleLine),
                    lineWidth: 1
                )
        )
    }

    private func compactPill(icon: String, text: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(theme.accentBright)
            Text(text)
                .font(theme.condensed(14.5, weight: .bold))
                .tracking(1.2)
                .foregroundStyle(theme.ivory)
        }
        .padding(.horizontal, 14)
        .frame(maxWidth: .infinity, minHeight: 44)
        .background(theme.surface)
        .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 9, style: .continuous)
                .stroke(theme.subtleLine, lineWidth: 1)
        )
    }
}
