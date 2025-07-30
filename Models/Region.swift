// Models/Region.swift

import Foundation

struct Region: Codable, Identifiable, Hashable {
    // Use the region code itself as unique ID
    var id: String { code }

    let code: String
    let name: String
    let licenseExample: String?
    let wikiLink: String?
    let funFact: String?
    let population: Int?     // now optional
    let latitude: Double?    // now optional
    let longitude: Double?   // now optional
}
