import SwiftUI

struct AlbumView: View {
    @ObservedObject private var data = RegionData.shared
    @AppStorage("statsRefresh") private var statsRefresh = false

    private var collectedCodes: Set<String> {
        let defaults = UserDefaults.standard
        return Set(data.regions.map(\.code).filter { defaults.bool(forKey: $0) })
    }

    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Länder").font(.headline)) {
                    ForEach(data.allCountries) { country in
                        let found = country.regions.filter { collectedCodes.contains($0.code) }.count
                        let total = country.regions.count

                        NavigationLink {
                            CountryDetailView(country: country)
                        } label: {
                            HStack(spacing: 12) {
                                Text(flagEmoji(for: country.id))
                                    .font(.largeTitle)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(country.name)
                                        .font(.headline)
                                    Text("\(found) von \(total) Kennzeichen – \(Int(Double(found)/Double(total)*100))%")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    // **Hier** binden wir nur die Section an den Flag,
                    // nicht die ganze List!
                    .id(statsRefresh)
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Sammelalbum")
        }
    }

    private func flagEmoji(for countryCode: String) -> String {
        countryCode
            .uppercased()
            .unicodeScalars
            .compactMap { UnicodeScalar(127397 + $0.value) }
            .map(String.init)
            .joined()
    }
}
