import SwiftUI
import MapKit

struct RegionDetailView: View {
    let region: Region
    let countryName: String            // der Länder‑Name für unseren Back‑Button

    @Environment(\.dismiss) private var dismiss
    @State private var mapRegion: MKCoordinateRegion

    // Initializer übernimmt jetzt auch countryName
    init(region: Region, countryName: String) {
        self.region = region
        self.countryName = countryName

        if let lat = region.latitude, let lon = region.longitude {
            _mapRegion = State(initialValue:
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: lat, longitude: lon),
                    span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
                )
            )
        } else {
            _mapRegion = State(initialValue:
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: 0, longitude: 0),
                    span: MKCoordinateSpan(latitudeDelta: 1, longitudeDelta: 1)
                )
            )
        }
    }

    var body: some View {
        List {
            // 1) Details
            Section(header:
                Text("Details")
                    .font(.subheadline).bold()
                    .foregroundColor(.secondary)
            ) {
                HStack {
                    Text("Kürzel")
                        .font(.subheadline)
                    Spacer()
                    Text(region.code)
                        .font(.body.monospaced())
                }
                if let example = region.licenseExample, !example.isEmpty {
                    HStack {
                        Text("Beispiel")
                            .font(.subheadline)
                        Spacer()
                        Text(example)
                            .font(.body.monospaced())
                    }
                }
                if let pop = region.population {
                    HStack {
                        Text("Einwohner")
                            .font(.subheadline)
                        Spacer()
                        Text(pop.formatted(.number.grouping(.automatic)))
                            .font(.body)
                    }
                }
                if let link = region.wikiLink,
                   let url = URL(string: link) {
                    Link(destination: url) {
                        HStack {
                            Text("Wikipedia")
                                .font(.subheadline)
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                                .foregroundColor(.blue)
                        }
                    }
                }
            }

            // 2) Fun Fact
            if let fact = region.funFact, !fact.isEmpty {
                Section(header:
                    Text("Fun Fact")
                        .font(.subheadline).bold()
                        .foregroundColor(.secondary)
                ) {
                    Text(fact)
                        .font(.body)
                }
            }

            // 3) Karte + Koordinaten in einer Section
            if let lat = region.latitude, let lon = region.longitude {
                Section(header:
                    Text("Karte")
                        .font(.subheadline).bold()
                        .foregroundColor(.secondary)
                ) {
                    HStack {
                        Text("Koordinaten")
                            .font(.subheadline)
                        Spacer()
                        Text("\(String(format: "%.4f", lat)), \(String(format: "%.4f", lon))")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.bottom, 4)

                    Map(
                        coordinateRegion: $mapRegion,
                        annotationItems: [region]
                    ) { _ in
                        MapMarker(
                            coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon)
                        )
                    }
                    .frame(height: 200)
                    .cornerRadius(8)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle(region.name)
        .navigationBarTitleDisplayMode(.inline)

        // 1) verstecke den Standard‑Backbutton
        .navigationBarBackButtonHidden(true)

        // 2) füge nur einen eigenen Button links ein
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                        Text(countryName)
                    }
                }
            }
        }
    }
}

struct RegionDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            RegionDetailView(
                region: Region(
                    code: "W",
                    name: "Wien",
                    licenseExample: "W‑12345 A",
                    wikiLink: "https://de.wikipedia.org/wiki/Wien",
                    funFact: "Wien ist die einzige Metropole der Welt mit Weinbau innerhalb der Stadtgrenzen.",
                    population: 1975498,
                    latitude: 48.2082,
                    longitude: 16.3738
                ),
                countryName: "Österreich"
            )
        }
    }
}
