import SwiftUI

struct CountryRow: View {
    let country: Country
    let collectedCodes: Set<String>

    var collectedCount: Int {
        country.regions.filter { collectedCodes.contains($0.code) }.count
    }

    var body: some View {
        HStack(spacing: 16) {
            Text(flagEmoji(for: country.id))
                .font(.system(size: 40))

            VStack(alignment: .leading, spacing: 4) {
                Text(country.name)
                    .font(.headline)
                    .foregroundColor(.primary)

                Text("\(collectedCount) von \(country.regions.count) Regionen")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            ProgressView(value: Double(collectedCount), total: Double(country.regions.count))
                .frame(width: 100)
        }
        .padding(.vertical, 8)
    }
}
