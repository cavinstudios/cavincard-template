# Digital Card Template — Marketing & Sales Guide

## Product Overview

**Digital Card Template** is a white-label iOS app that lets professionals and local businesses share their contact information, website, and services with a single tap — no app download required for the recipient.

It's built to be rebranded and resold: one codebase, unlimited client apps. Each client gets their own isolated App Store listing with their own name, colors, phone, email, website, and service area.

---

## What the App Does (Customer Value Prop)

### 1. Tap-to-Beam Live Card (iPhone-to-iPhone)
Open the card in Safari, hold the tops of two iPhones together (iOS 17+ "Bringing Devices Together"), and the live web card beams directly onto their screen. Works instantly — no QR scan, no app install for the recipient.

### 2. Auto-Bright Scan QR Code
Full-screen QR code that automatically boosts screen brightness for fast scanning by any iPhone or Android camera, then restores brightness when closed.

### 3. NameDrop-Ready Contact Card
One-tap save of the business contact into iOS Contacts. When set as **My Card**, Apple's NameDrop shows a custom poster + clickable card URL when two iPhones come close.

### 4. Action Button / Siri Shortcuts
Registers native iOS shortcuts — "Tap-Beam Live Card," "Open Business Card," "Show QR Code," "Write Blank NFC Tag" — assignable to the iPhone Action Button or Lock Screen.

### 5. Blank NFC Tag Writer
Programs separate rewritable NTAG213 / NTAG215 NFC cards or anti-metal phone-back stickers with the business URL. iPhone or Android taps the sticker → opens the live card instantly. Includes payment-card safety warnings.

---

## Target Audience

| Segment | Use Case |
|---------|----------|
| Local service businesses | Plumbers, electricians, cleaners, handymen |
| Real estate agents | Property cards with listing links |
| Coaches & consultants | Booking links + service areas |
| Creators & freelancers | Portfolio + contact in one tap |
| Trades & field services | NFC stickers on trucks/equipment |

---

## Pricing Model (Suggested)

| Tier | Price | Includes |
|------|-------|----------|
| **Setup + White-Label Build** | $499–$999 one-time | Custom identity, theme, bundle ID, app icon, App Store submission |
| **Monthly Hosting** | $29–$49/mo | Live web card URL, SSL, QR code, analytics |
| **App Store Maintenance** | $99–$199/yr | Updates, iOS compatibility, re-submission |

---

## Competitive Advantage

| Feature | Digital Card Template | Typical Competitor |
|---------|----------------------|-------------------|
| Native iOS app | ✅ | ❌ (web-only or generic app) |
| Custom App Store listing per client | ✅ | ❌ (shared subdomain) |
| NFC tag writer built-in | ✅ | ❌ |
| Action Button shortcuts | ✅ | ❌ |
| No per-recipient app required | ✅ | ✅ |
| White-label / resellable | ✅ | ❌ |
| One codebase, unlimited clients | ✅ | ❌ |

---

## Client Onboarding (30 minutes per client)

1. **Branch from `main`**: `git switch --no-track -c mac/<client> origin/main`
2. **Set bundle ID** in `project.yml`: `com.<client>.<clientapp>`
3. **Set display name** in `CavinCard/Info.plist`
4. **Add client files**: `CavinCard/Models/<Client>Identity.swift` + `CavinCard/Theme/<Client>Theme.swift`
5. **Set brand** in `CavinCard/CavinCardApp.swift` `init()`
6. **Replace app icon**: `AppIcon-1024.png`, then `xcodegen generate`
7. **Build, test, submit** to App Store Connect under the client's own app record

See `SHIPPING.md` for the complete checklist.

---

## What's Included in the Repo

- Native SwiftUI iOS app (iOS 17+, Xcode 16)
- White-label architecture (`ClientIdentity` + `CardTheme` protocols + `Brand.shared` singleton)
- Programmatic brand emblem & contact poster (no image dependencies)
- CoreNFC blank tag writer (NTAG213/215)
- App Shortcuts for Action Button / Siri
- QR code generator with theme-aware colors
- Contact import for Apple NameDrop
- Unit tests (5 tests, all passing)
- `SHIPPING.md` — client onboarding + App Store checklist

---

## What You Need to Sell

| Item | Responsibility |
|------|---------------|
| Apple Developer account ($99/yr) | You (required for App Store + NFC entitlement) |
| App Store Connect app record per client | You |
| Custom app icon per client (1024×1024 PNG) | You or your designer |
| Privacy Policy URL | You (required by Apple) |
| Client's live web card URL | The client |
| Client's logo / brand colors | The client |

---

## Quick Start: Marketing in 5 Steps

1. **Open the project**: `open DigitalCardTemplate.xcodeproj` in Xcode
2. **Run on simulator/device**: Select iPhone 17, press Cmd+R
3. **Capture screenshots**: Card tab + Setup tab at iPhone 14/15/16 Pro sizes (use these for App Store listings)
4. **Set up a client branch**: `git switch --no-track -c mac/<client> origin/main`
5. **White-label**: Set their bundle ID, identity, theme, icon — then submit to App Store Connect

---

## App Preview Screenshots Needed

App Store listings require screenshots. Since AI image-generation credits are depleted, capture these directly from the running app:

| Screenshot | View | Device Size |
|------------|------|-------------|
| Card preview | Tab 1 — Executive Card | iPhone 15 Pro (390×844) |
| Setup preview | Tab 2 — Tap & NFC Setup | iPhone 15 Pro (390×844) |
| QR sheet | Show Scan QR modal | iPhone 15 Pro (390×844) |
| iPad version | Either tab | iPad Pro (2048×2732) |

Run the app in Xcode, use **Cmd+Shift+4** (macOS) or the simulator's **File → Save Screen Shot** to capture each view.

---

## Repository

`https://github.com/cavinstudios/cavincard-template` — branch `main` is the clean commercial template. Each client ships from their own branch, never touching another client's app.

