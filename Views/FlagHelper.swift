// Kennzeichen/Views/FlagHelper.swift

import Foundation

/// Gibt das Landesflaggen‑Emoji für einen ISO‑Code zurück (z.B. "DE" → 🇩🇪)
func flagEmoji(for countryCode: String) -> String {
    countryCode
        .uppercased()
        .unicodeScalars
        .compactMap { UnicodeScalar(127397 + $0.value) }
        .map { String($0) }
        .joined()
}
