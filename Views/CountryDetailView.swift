// CountryDetailView.swift

import SwiftUI

struct CountryDetailView: View {
    let country: Country

    @State private var searchText = ""
    @State private var filter: Filter = .all
    @State private var path: [Region] = []
    @AppStorage("statsRefresh") private var statsRefresh = false

    private enum Filter: String, CaseIterable, Identifiable {
        case all     = "Alle"
        case found   = "Gefunden"
        case missing = "Nicht gefunden"
        var id: String { rawValue }
    }

    private func isCollected(_ code: String) -> Bool {
        UserDefaults.standard.bool(forKey: code)
    }

    private var searchedRegions: [Region] {
        guard !searchText.isEmpty else { return country.regions }
        let lower = searchText.lowercased()
        return country.regions.filter {
            $0.code.lowercased().contains(lower)
            || $0.name.lowercased().contains(lower)
        }
    }

    private var displayRegions: [Region] {
        switch filter {
        case .all:     return searchedRegions
        case .found:   return searchedRegions.filter { isCollected($0.code) }
        case .missing: return searchedRegions.filter { !isCollected($0.code) }
        }
    }

    var body: some View {
        NavigationStack(path: $path) {
            List {
                // 1) Info‑Text
                Section {
                    Text("Hier werden alle Kennzeichen dieses Landes angezeigt. Du kannst gezielt nach bestimmten Kennzeichen suchen, nach gefunden oder nicht gefunden Kennzeichen filtern und dir für jedes Kennzeichen weitere Details wie z.B. Funfacts anzeigen lassen.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .padding(.vertical, 4)
                }
                .listRowSeparator(.hidden)

                // 2) Filter‑Label direkt auf Hintergrund
                Text("Filter")
                    .font(.system(size: 16))
                    .foregroundColor(.secondary)
                    .padding(.top, 8)
                    .listRowSeparator(.hidden)

                // 3) Breiter Picker direkt im List‑Hintergrund
                Picker("", selection: $filter) {
                    ForEach(Filter.allCases) { f in
                        Text(f.rawValue).tag(f)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .listRowInsets(EdgeInsets()) // entfernt standard‑Insets
                .listRowSeparator(.hidden)

                // 4) Regionen‑Liste
                Section {
                    ForEach(displayRegions, id: \.code) { region in
                        Button {
                            path.append(region)
                        } label: {
                            HStack {
                                Text(region.code)
                                    .font(.body.monospaced())
                                    .foregroundColor(isCollected(region.code) ? .green : .primary)
                                    .frame(width: 50, alignment: .leading)
                                Text(region.name)
                                    .foregroundColor(.primary)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.secondary)
                            }
                            .padding(.vertical, 4)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .id(statsRefresh)
            .listStyle(.insetGrouped)
            .navigationTitle(country.name)
            .searchable(text: $searchText, prompt: "Kürzel oder Stadtname suchen")
            .navigationDestination(for: Region.self) { region in
                RegionDetailView(region: region, countryName: country.name)
            }
        }
    }
}

struct CountryDetailView_Previews: PreviewProvider {
    static var previews: some View {
        CountryDetailView(country: RegionData.shared.allCountries.first!)
    }
}
