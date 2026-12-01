# Digital Card Template — Shipment & White-Label Guide

This repo is a **white-label iOS digital business card app**. The same codebase ships as any number of branded client apps — each as a separate, isolated App Store listing. The default build is a neutral commercial template (not tied to any person).

## What the App Does

- **Tap-to-Beam Live Card** — opens the client's web card in Safari; two iPhones held together (iOS 17+ "Bringing Devices Together") beam the card via AirDrop.
- **Auto-Bright Scan QR** — full-screen QR that boosts screen brightness for iPhone/Android scanning, then restores brightness.
- **NameDrop Contact Importer** — one-tap save of the client's verified contact into iOS Contacts, settable as **My Card** so Lock Screen NameDrop shows a custom poster + clickable URL.
- **Action Button / Siri Shortcuts** — "Tap-Beam Live Card," "Open Business Card," "Show QR Code," "Write Blank NFC Tag."
- **CoreNFC Blank Tag Writer** — programs separate rewritable NTAG213/NTAG215 cards or phone-back stickers with the client's URL, verifies read-back, includes payment-card safety warnings.

## How to Rebrand for a New Client

To ship a new client's app, add **two files** and flip one line — no view code changes:

1. **`CavinCard/Models/<Client>Identity.swift`** — `ClientIdentity` conformance (name, title, company, phone, email, URLs, service area, capabilities). See `JohnHadleyIdentity.swift` / `CavinIdentity.swift` as templates.

2. **`CavinCard/Theme/<Client>Theme.swift`** — `CardTheme` conformance (colors, gradients, typography). See `DivingTheme.swift` / `CavinTheme.swift` / `TemplateTheme.swift`.

3. In **`CavinCard/CavinCardApp.swift`** `init()`, set:
   ```swift
   Brand.shared.theme = <Client>Theme()
   Brand.shared.identity = <Client>Identity()
   ```

4. Update `project.yml` / `CavinCard/Info.plist`:
   - `PRODUCT_BUNDLE_IDENTIFIER` → `com.<client>.<clientapp>` (critical for isolation)
   - `bundleIdPrefix` → `com.<client>`
   - Target / scheme name → `<Client>Card`
   - `CFBundleDisplayName` → client name
   - URL scheme → derived from client profile URL scheme
   - `NFCReaderUsageDescription` / `NSContactsUsageDescription` → client name

5. Replace app icon: `AppIcon-1024.png` with the client's 1024×1024 PNG, then `xcodegen generate`.

6. Update `CavinCardTests.swift` to assert the new client's constants.

## Build, Test, and Run

Requires Xcode 16+, iOS 17+ deployment target.

```bash
# Regenerate the Xcode project (if you edit project.yml)
xcodegen generate

# Build for simulator
xcodebuild -scheme DigitalCardTemplate \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -configuration Debug build

# Run unit tests
xcodebuild -scheme DigitalCardTemplate \
  -destination 'platform=iOS Simulator,name=iPhone 17' \
  -configuration Debug test

# Open in Xcode (to sign & run on a physical iPhone)
open DigitalCardTemplate.xcodeproj
```

- Select target → **Signing & Capabilities** → choose your Apple Team.
- **Paid Developer Account:** keep **Near Field Communication Tag Reading** enabled (built-in NFC writer).
- **Free Personal Team:** remove the NFC capability — everything except the NFC writer works.

## Per-Client Isolation (critical — read before shipping any client)

Each client ships as a **separate, isolated iOS app**. They never share an App Store listing, never share an installation, and **updating one client's app never touches another client's app.**

### Why: Bundle Identifier

iOS identifies an app by its `CFBundleIdentifier`. Two apps with different bundle IDs are completely separate:

| Client | Bundle ID | App Store listing | Installation | Updates |
|--------|-----------|-------------------|--------------|---------|
| John Hadley | `com.johnhadley.texasjdcdiving` | Separate | Separate | Only John Hadley's app updates |
| Client B | `com.clientb.app` | Separate | Separate | Only Client B's app updates |

### Git Workflow Per Client

The template repo (`cavinstudios/cavincard-template`, `main`) is the **clean master**. Never build a client directly on `main`; never merge one client's changes into another client's line of work.

1. **Branch from `main`:**
   ```bash
   git fetch --prune
   git switch --no-track -c mac/<client> origin/main
   ```
2. **Make client-specific changes only on that branch** (bundle ID, display name, identity/theme files, icon).
3. **Commit on the client branch, push the client branch:**
   ```bash
   git push -u origin mac/<client>
   ```
4. **Build & submit from the client branch** — each client gets its own Xcode archive and its own App Store Connect record.

**Never:**
- Push Client A's bundle ID or identity into Client B's branch
- Build two clients from the same working tree without switching branches
- Commit client-specific data (bundle ID, URLs, contact info) to `main`

`main` stays clean and generic (`TemplateIdentity` / `TemplateTheme`). Every real client lives on its own branch.

### App Store Connect

Create a **separate app record** for each client using that client's bundle ID. Do not reuse one app record across clients.

## Shipment Checklist

| Item | Status | Notes |
|------|--------|-------|
| Code builds cleanly | ✅ | `xcodebuild build` succeeds |
| Unit tests pass | ✅ | 5 tests, 0 failures |
| Default **App Icon** present | ✅ | Template icon generated (`AppIcon-1024.png`) |
| Client app icon (per client) | ❌ **NEEDED** | Replace `AppIcon-1024.png` with client's 1024×1024 PNG, then `xcodegen generate` |
| Launch screen color | ✅ | `LaunchBackground` = deep slate |
| App Store screenshots | ❌ | Capture from simulator/device at iPhone 14/15/16 Pro sizes |
| App description, keywords, category | ❌ | Write in App Store Connect (see `MARKETING.md`) |
| Privacy Policy URL | ❌ | Required by Apple (app handles contacts, NFC, URLs) |
| NFC + Contacts usage strings | ✅ | In `Info.plist`, client-specific |
| TestFlight / App Store Connect upload | ❌ | Via Xcode or Transporter after signing |
| Per-client build automation | ❌ | Consider `fastlane` or GitHub Actions per client |

## Marketing

See `MARKETING.md` for product positioning, target audience, pricing model, and sales copy.

## Architecture Summary

- `Brand` (`@MainActor` singleton) — holds active `theme` / `identity`. Views and services read `Brand.shared.theme` / `Brand.shared.identity`.
- `ClientIdentity` protocol — one conformance per client.
- `CardTheme` protocol — one conformance per client.
- `BrandEmblemView` / `BrandContactPosterView` — programmatic SwiftUI drawings (no bundled image dependencies).
- Neutral template build on `main`; example clients (John Hadley, Chris Cavin) preserved as reference.

## Repository Notes

- Git branch: `mac/texas-jdc-diving-card` (Mac machine namespace per the multi-machine protocol).
- Do not commit to `main` directly; integrate via PR into `main` (operator approval).
- `.env*`, `node_modules`, build output are per-machine and not shared.
