# CavinCard — Executive Digital Card Companion (iOS)

Native SwiftUI iOS companion app for **Chris Cavin, CEO — Cavin Specialized Transport**, built to share the live executive web card at `https://cavinspecializedtransport.com/chris-cavin/` from an iPhone with zero third-party dependencies.

## Features
- **AirDrop Proximity Tap-to-Share (`ShareLink` + `SFSafariViewController`):** Open the card and hold the top edge of Chris's iPhone near another iPhone (iOS 17+ **Bringing Devices Together**) to beam `https://cavinspecializedtransport.com/chris-cavin/` straight onto their screen.
- **Auto-Bright Scan QR Mode (`CoreImage`):** Full-screen obsidian-and-gold QR sheet that automatically boosts screen brightness for instant iPhone & Android camera scanning and restores previous brightness on close.
- **Action Button / Siri / Shortcuts (`AppIntents`):** Registers **Open Executive Card**, **Show Scan QR**, and **Write Blank NFC Tag** so you can bind Chris's card directly to the iPhone Action Button or Lock Screen.
- **NameDrop Contact Importer (`ContactsUI`):** 1-tap save of Chris Cavin's verified executive contact card into iOS Contacts so it can be set as **My Card** for Apple NameDrop.
- **Built-in `CoreNFC` Blank Tag Writer:** Programs separate blank rewritable **NTAG213 / NTAG215** cards or anti-metal phone-back NFC stickers with `https://cavinspecializedtransport.com/chris-cavin/`, keeps tags unlocked, verifies read-back, and rejects non-NDEF payment cards (never scan a Cash App debit card).

## Installing onto Your iPhone from Xcode
1. Open `CavinCard.xcodeproj` in Xcode (regenerate anytime via `xcodegen generate`).
2. Select target **CavinCard** → **Signing & Capabilities** → choose your **Team**.
   - **Paid Apple Developer Account:** Keep **Near Field Communication Tag Reading** enabled for the built-in CoreNFC writer.
   - **Free Personal Team Apple ID:** Click the trash icon next to **Near Field Communication Tag Reading** under *Signing & Capabilities* to install immediately (AirDrop tap-to-share, Auto-Bright QR, Action Button Shortcuts, and NameDrop Contact Import all work with a free Apple ID).
3. Connect your iPhone via USB, select it as the run destination, and press **Cmd+R**.

## Regenerating the Xcode Project
```bash
cd /Users/chasecavin/cavin-card-ios
xcodegen generate
```
