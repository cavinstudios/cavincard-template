# Texas JDC Diving Card — Executive Digital Card Companion (iOS)

Native SwiftUI iOS companion app for **John Hadley, Owner / Master Diver — Texas JDC Diving**, built to share the live business card at `https://texasjdcdiving.com/john-hadley/` from an iPhone with zero third-party dependencies.

This is a **white-label** build: the same codebase ships as any number of branded digital-card apps. The original **Chris Cavin / Cavin Specialized Transport** client is preserved in the codebase (`CavinIdentity` / `CavinTheme`) and can be rebuilt by flipping `Brand.shared` in `CavinCardApp.swift`.

## Features
- **AirDrop Proximity Tap-to-Share (`ShareLink` + `SFSafariViewController`):** Open the card and hold the top edge of your iPhone near another iPhone (iOS 17+ **Bringing Devices Together**) to beam `https://texasjdcdiving.com/john-hadley/` straight onto their screen.
- **Auto-Bright Scan QR Mode (`CoreImage`):** Full-screen obsidian-and-teal QR sheet that automatically boosts screen brightness for instant iPhone & Android camera scanning and restores previous brightness on close.
- **Action Button / Siri / Shortcuts (`AppIntents`):** Registers **Tap-Beam Business Card**, **Open Business Card**, **Show Scan QR**, and **Write Blank NFC Tag** so you can bind John Hadley's card directly to the iPhone Action Button or Lock Screen.
- **NameDrop Contact Importer (`ContactsUI`):** 1-tap save of John Hadley's verified business contact card into iOS Contacts so it can be set as **My Card** for Apple NameDrop.
- **Built-in `CoreNFC` Blank Tag Writer:** Programs separate blank rewritable **NTAG213 / NTAG215** cards or anti-metal phone-back NFC stickers with `https://texasjdcdiving.com/john-hadley/`, keeps tags unlocked, verifies read-back, and rejects non-NDEF payment cards (never scan a Cash App debit card).

## Client (this build)
- **Name:** John Hadley
- **Business:** Texas JDC Diving
- **Site:** texasjdcdiving.com
- **Phone:** +1 (832) 286-6530
- **Email:** john@texasjdcdiving.com
- **Service area:** Texas Gulf Coast — Galveston, Freeport & offshore rigs

## Branding (this build)
Deep ocean navy (`#0B172A`) + teal (`#14B8A6`) — professional aquatic brand. Emblem and contact poster are drawn programmatically in SwiftUI (no bundled image assets required).

## Installing onto Your iPhone from Xcode

1. Open `TexasJDCDivingCard.xcodeproj` in Xcode (regenerate anytime via `xcodegen generate`).
2. Select target **TexasJDCDivingCard** → **Signing & Capabilities** → choose your **Team**.
   - **Paid Apple Developer Account:** Keep **Near Field Communication Tag Reading** enabled for the built-in CoreNFC writer.
   - **Free Personal Team Apple ID:** Click the trash icon next to **Near Field Communication Tag Reading** under *Signing & Capabilities* to install immediately (AirDrop tap-to-share, Auto-Bright QR, Action Button Shortcuts, and NameDrop Contact Import all work with a free Apple ID).
3. Connect your iPhone via USB, select it as the run destination, and press **Cmd+R**.

## Regenerating the Xcode Project
```bash
cd /Users/chasecavin/cavin-card-ios
xcodegen generate
```

## Building & Testing
```bash
# Build for simulator
xcodebuild -scheme TexasJDCDivingCard \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -configuration Debug build

# Run unit tests
xcodebuild -scheme TexasJDCDivingCard \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -configuration Debug test
```

## Selling & Shipping This App
See **`SHIPPING.md`** for the white-label rebranding process, per-client build steps, and the App Store shipment checklist (custom app icon required before shipping).

## Multi-Machine Protocol
See the global contract in `~/code/cavin-dev-env/CLAUDE.md` (or `~/AGENTS.md`). Branch namespace: `mac/<topic>` on this machine. Integrate only through PRs into `main` (operator approval).
