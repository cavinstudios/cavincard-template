# Texas JDC Diving Card — Shipment & White-Label Guide

This repo is now a **white-label executive digital business card app**. The same codebase ships as any number of branded iOS apps — currently configured for **John Hadley / Texas JDC Diving** (`texasjdcdiving.com`), with the original **Chris Cavin / Cavin Specialized Transport** client preserved for reference.

## What this is (real-life product model)

The app is a native iOS companion that wraps a client's live web business card. It provides:

- **Tap-Beam Live Card** — opens the client's web card in Safari so two iPhones held together beam the card via AirDrop ("Bringing Devices Together").
- **Auto-Bright QR sheet** — full-screen QR that boosts screen brightness for iPhone/Android camera scanning, then restores brightness.
- **NameDrop Contact Importer** — one-tap save of the client's verified contact into iOS Contacts, settable as **My Card** so Lock Screen NameDrop shows the custom poster + clickable card URL.
- **Action Button / Siri Shortcuts** — "Tap-Beam Business Card", "Open Business Card", "Show Scan QR", "Write Blank NFC Tag".
- **CoreNFC Blank Tag Writer** — programs a separate blank NTAG213/NTAG215 card or anti-metal phone-back sticker with the client's URL, keeps it unlocked, and verifies read-back. Includes payment-card safety warnings.

Business model: sell a branded build of this app to each client, with their identity, theme, and live card URL wired in.

## How to rebrand for a new client (the sellable part)

To ship a new client's app, add **two files** and flip one line — no view code changes:

1. **`CavinCard/Models/<Client>Identity.swift`** — a `ClientIdentity` conformance with the client's name, title, company, phone, email, URLs, service area, capabilities. See `JohnHadleyIdentity.swift` as the template.

2. **`CavinCard/Theme/<Client>Theme.swift`** — a `CardTheme` conformance with the client's colors and gradients. See `DivingTheme.swift` (ocean navy + teal) as the template.

3. In **`CavinCardApp.swift`** `init()`, set:
   ```swift
   Brand.shared.theme = <Client>Theme()
   Brand.shared.identity = <Client>Identity()
   ```

4. Update `project.yml` / `Info.plist`:
   - `PRODUCT_BUNDLE_IDENTIFIER` → `com.<client>.<client>card`
   - `CFBundleDisplayName` → client name
   - URL scheme → `<client>card`
   - `NFCReaderUsageDescription` / `NSContactsUsageDescription` → client name

5. Update `CavinCardTests.swift` to assert the new client's constants.

The original **Cavin** client remains intact under `CavinIdentity` / `CavinTheme` — flip `Brand.shared` to those to rebuild Chris Cavin's app from the same codebase.

## Build, test, and run

Requires Xcode 16+, iOS 17+ deployment target.

```bash
# Regenerate the Xcode project (if you edit project.yml)
xcodegen generate

# Build for simulator
xcodebuild -scheme TexasJDCDivingCard \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -configuration Debug build

# Run unit tests
xcodebuild -scheme TexasJDCDivingCard \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -configuration Debug test

# Open in Xcode (to sign & run on a physical iPhone)
open TexasJDCDivingCard.xcodeproj
```

- Select target → **Signing & Capabilities** → choose your Apple Team.
- **Paid Developer Account:** keep **Near Field Communication Tag Reading** enabled (built-in NFC writer).
- **Free Personal Team:** remove the NFC capability (trash icon) — everything except the NFC writer works (tap-beam, QR, shortcuts, contact import).

## Per-Client Isolation (critical — read before shipping any client)

Each client ships as a **separate, isolated iOS app**. They never share an App Store listing, never share an installation, and **updating one client's app never touches another client's app.**

### Why they're isolated: the Bundle Identifier

iOS identifies an app by its `CFBundleIdentifier` (set in `project.yml` as `PRODUCT_BUNDLE_IDENTIFIER`). Two apps with different bundle IDs are completely separate:

| Client | Bundle ID | App Store listing | Installation | Updates |
|--------|-----------|-------------------|--------------|---------|
| John Hadley | `com.johnhadley.texasjdcdiving` | Separate | Separate | Only John Hadley's app updates |
| Client B | `com.clientb.app` | Separate | Separate | Only Client B's app updates |

If you push an update to `com.johnhadley.texasjdcdiving`, **only phones with that exact app installed receive it.** A phone with Client B's app (`com.clientb.app`) sees nothing.

### Git workflow per client (never clobber another client)

The template repo (`cavinstudios/cavincard-template`, `main`) is the **clean master**. Never build a client directly on `main` and never merge one client's changes into another client's line of work.

1. **Branch from `main`** for each client:
   ```bash
   git fetch --prune
   git switch --no-track -c mac/john-hadley origin/main
   ```
2. **Make client-specific changes only on that branch:**
   - `project.yml`: new `PRODUCT_BUNDLE_IDENTIFIER`, `bundleIdPrefix`, target/scheme name, URL scheme
   - `CavinCard/Info.plist`: new `CFBundleDisplayName`
   - `CavinCard/CavinCardApp.swift`: `Brand.shared.theme = <Client>Theme()` / `Brand.shared.identity = <Client>Identity()`
   - New files: `CavinCard/Models/<Client>Identity.swift`, `CavinCard/Theme/<Client>Theme.swift`
   - New icon: replace `AppIcon-1024.png`, run `xcodegen generate`
3. **Commit on the client branch**, then push the client branch:
   ```bash
   git push -u origin mac/john-hadley
   ```
4. **Build & submit from the client branch** — each client gets its own Xcode archive and its own App Store Connect record.

**Never:**
- Push Client A's bundle ID or identity into Client B's branch
- Build two clients from the same working tree without switching branches
- Commit client-specific data (bundle ID, URLs, contact info) to `main`

`main` stays clean and generic (the `TemplateIdentity` / `TemplateTheme` neutral build). Every real client lives on its own branch.

### App Store Connect

Create a **separate app record** for each client in App Store Connect, using that client's bundle ID. Do not reuse one app record across clients — that would cause the exact update collisions you want to avoid.

## Shipment checklist (App Store / real-life release)

Before selling and shipping a client's app, complete these:

| Item | Status | Notes |
|------|--------|-------|
| Code builds cleanly | ✅ | `xcodebuild build` succeeds |
| Unit tests pass | ✅ | 5 tests, 0 failures |
| Custom **App Icon** (1024×1024 PNG) | ❌ **NEEDED** | Currently uses the legacy Cavin icon asset. You must replace `CavinCard/Assets.xcassets/AppIcon.appiconset/AppIcon-1024.png` with the client's icon, then `xcodegen generate`. I cannot create image assets (image-generation credits depleted) — obtain the client's logo/icon and add it here. |
| Launch screen color | ✅ | `LaunchBackground` = deep navy (`LaunchBackground.colorset`) |
| App Store screenshots (6.5" + 5.5") | ❌ | Capture from the simulator/device at authority viewports |
| App description, keywords, category | ❌ | Write in App Store Connect |
| Privacy Policy URL | ❌ | Required (app handles contacts, NFC, URLs) |
| NFC + Contacts usage strings | ✅ | In `Info.plist`, client-specific |
| TestFlight / App Store Connect upload | ❌ | Via Xcode or Transporter after signing |
| Per-client build/release automation | ❌ | Consider `fastlane` or a CI pipeline (GitHub Actions) that runs `xcodegen` + `xcodebuild` per client identity |

### App icon (required before shipping)

The app icon is the only hard image dependency. Place the client's `1024×1024` PNG at:
```
CavinCard/Assets.xcassets/AppIcon.appiconset/AppIcon-1024.png
```
then regenerate: `xcodegen generate`. All other graphics (emblem, contact poster) are drawn programmatically in SwiftUI — no image files needed.

## Architecture summary

- `Brand` (`@MainActor` singleton) — holds the active `theme` (`any CardTheme`) and `identity` (`any ClientIdentity`). Views and services read `Brand.shared.theme` / `Brand.shared.identity`.
- `ClientIdentity` protocol — one conformance per client (name, contact, URLs, capabilities, service area).
- `CardTheme` protocol — one conformance per client (colors, gradients, typography).
- `BrandEmblemView` / `BrandContactPosterView` — programmatic SwiftUI drawings used as the contact photo and poster share image (no bundled image assets).
- Original Cavin client preserved as `CavinIdentity` / `CavinTheme` for multi-client proof-of-concept.

## Repository notes

- Git branch: `mac/texas-jdc-diving-card` (Mac machine namespace per the multi-machine protocol).
- Do not commit to `main` directly; integrate via PR into `main` (operator approval).
- `.env*`, `node_modules`, build output are per-machine and not shared.
