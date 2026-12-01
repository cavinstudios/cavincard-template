import Foundation
#if canImport(CoreNFC)
@preconcurrency import CoreNFC
#endif

@MainActor
final class NFCWriterService: NSObject, ObservableObject {
    enum State: Equatable {
        case idle
        case scanning
        case success(String)
        case error(String)
    }

    @Published private(set) var state: State = .idle

    var isSupportedOnDevice: Bool {
        #if canImport(CoreNFC)
        return NFCNDEFReaderSession.readingAvailable
        #else
        return false
        #endif
    }

    #if canImport(CoreNFC)
    private var session: NFCNDEFReaderSession?
    #endif

    /// Captured on the main actor when writing begins; read only from the
    /// nonisolated NFC delegate callbacks. Safe because the URL never changes
    /// during a write session.
    private nonisolated(unsafe) var writeURL: URL?
    private nonisolated(unsafe) var writeURLString: String?

    func startWritingClientURL() {
        #if canImport(CoreNFC)
        guard NFCNDEFReaderSession.readingAvailable else {
            state = .error("NFC writing is only available on a physical iPhone (iPhone 7 or newer). Use Share via QR or AirDrop from this screen instead.")
            return
        }

        // Capture on the main actor so the nonisolated delegate can use them.
        writeURL = Brand.shared.identity.profileURL
        writeURLString = Brand.shared.identity.profileURLString

        state = .scanning
        let newSession = NFCNDEFReaderSession(delegate: self, queue: nil, invalidateAfterFirstRead: false)
        newSession.alertMessage = "Hold a separate blank NTAG213 or NTAG215 card/sticker near the top of your iPhone. Never scan a Cash App debit card."
        session = newSession
        newSession.begin()
        #else
        state = .error("CoreNFC is unavailable on this platform.")
        #endif
    }

    func reset() {
        state = .idle
    }
}

#if canImport(CoreNFC)
extension NFCWriterService: NFCNDEFReaderSessionDelegate {
    nonisolated func readerSessionDidBecomeActive(_ session: NFCNDEFReaderSession) {}

    nonisolated func readerSession(_ session: NFCNDEFReaderSession, didInvalidateWithError error: Error) {
        let nsError = error as NSError
        // Ignore user-cancelled or expected single-read invalidation after success
        let isUserCancel = nsError.domain == NFCErrorDomain && nsError.code == NFCReaderError.readerSessionInvalidationErrorUserCanceled.rawValue
        let isFirstRead = nsError.domain == NFCErrorDomain && nsError.code == NFCReaderError.readerSessionInvalidationErrorFirstNDEFTagRead.rawValue

        Task { @MainActor in
            self.session = nil
            if isUserCancel || isFirstRead {
                if case .scanning = self.state {
                    self.state = .idle
                }
            } else if case .scanning = self.state {
                let raw = error.localizedDescription
                if raw.lowercased().contains("entitlement") || raw.lowercased().contains("capability") {
                    self.state = .error("In-app CoreNFC requires a paid Apple Developer account. Use the free NFC Tools app from the App Store link below to write blank NTAG213/215 tags instead.")
                } else {
                    self.state = .error(raw)
                }
            }
        }
    }

    nonisolated func readerSession(_ session: NFCNDEFReaderSession, didDetectNDEFs messages: [NFCNDEFMessage]) {}

    nonisolated func readerSession(_ session: NFCNDEFReaderSession, didDetect tags: [NFCNDEFTag]) {
        guard tags.count == 1, let tag = tags.first else {
            session.alertMessage = "Multiple NFC tags detected. Keep payment cards away and tap only one blank NTAG213/215 tag."
            session.restartPolling()
            return
        }

        guard let writeURL, let uriPayload = NFCNDEFPayload.wellKnownTypeURIPayload(url: writeURL) else {
            session.invalidate(errorMessage: "Unable to build NDEF URI payload.")
            return
        }
        let message = NFCNDEFMessage(records: [uriPayload])

        session.connect(to: tag) { connectError in
            if let connectError {
                session.invalidate(errorMessage: "Connection failed: \(connectError.localizedDescription)")
                Task { @MainActor in
                    self.state = .error("Connection failed: \(connectError.localizedDescription)")
                }
                return
            }

            tag.queryNDEFStatus { status, capacity, statusError in
                if let statusError {
                    session.invalidate(errorMessage: "Could not inspect tag: \(statusError.localizedDescription)")
                    Task { @MainActor in
                        self.state = .error("Could not inspect tag: \(statusError.localizedDescription)")
                    }
                    return
                }

                switch status {
                case .notSupported:
                    let msg = "Not a writable NDEF tag. Never scan or attempt to write to a Cash App debit card or payment chip."
                    session.invalidate(errorMessage: msg)
                    Task { @MainActor in self.state = .error(msg) }

                case .readOnly:
                    let msg = "This tag is locked (read-only). Use a separate blank rewritable NTAG213 or NTAG215 tag."
                    session.invalidate(errorMessage: msg)
                    Task { @MainActor in self.state = .error(msg) }

                case .readWrite:
                    guard capacity >= message.length else {
                        let msg = "Tag capacity (\(capacity)B) is too small for the URL (\(message.length)B). Use NTAG213 or NTAG215."
                        session.invalidate(errorMessage: msg)
                        Task { @MainActor in self.state = .error(msg) }
                        return
                    }

                    // Write NDEF URI record and intentionally keep tag UNLOCKED (rewritable)
                    tag.writeNDEF(message) { writeError in
                        if let writeError {
                            session.invalidate(errorMessage: "Write failed: \(writeError.localizedDescription)")
                            Task { @MainActor in
                                self.state = .error("Write failed: \(writeError.localizedDescription)")
                            }
                            return
                        }

                        // Read back immediately to verify exact URL written
                        tag.readNDEF { readMessage, readError in
                            if let readError {
                                session.invalidate(errorMessage: "Written, but read-back failed: \(readError.localizedDescription)")
                                Task { @MainActor in
                                    self.state = .error("Read-back verification failed: \(readError.localizedDescription)")
                                }
                                return
                            }

                            let verifiedURL = readMessage?.records.first?.wellKnownTypeURIPayload()?.absoluteString
                            if verifiedURL == self.writeURLString {
                                session.alertMessage = "Verified! Tag programmed (unlocked) with \(self.writeURLString ?? "")"
                                session.invalidate()
                                Task { @MainActor in
                                    self.state = .success("Programmed & verified: \(self.writeURLString ?? "") (tag kept rewritable)")
                                }
                            } else {
                                let msg = "Read-back mismatch (got \(verifiedURL ?? "empty")). Retry with a blank NTAG213/215 tag."
                                session.invalidate(errorMessage: msg)
                                Task { @MainActor in self.state = .error(msg) }
                            }
                        }
                    }

                @unknown default:
                    let msg = "Unknown NFC tag status."
                    session.invalidate(errorMessage: msg)
                    Task { @MainActor in self.state = .error(msg) }
                }
            }
        }
    }
}
#endif
