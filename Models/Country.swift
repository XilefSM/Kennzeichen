import Foundation

struct Country: Codable, Identifiable {
    let id: String         // z.B. "de"
    let name: String       // z.B. "Deutschland"
    let regions: [Region]
}
