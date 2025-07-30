// StatsView.swift

import SwiftUI

struct StatsView: View {
    @ObservedObject private var data = RegionData.shared

    private var collectedCodes: Set<String> { data.collectedCodes }
    private var collectedCount: Int { collectedCodes.count }
    private var totalCount:     Int { data.regions.count }
    private var percent:       Double { totalCount == 0 ? 0 : Double(collectedCount) / Double(totalCount) }

    private struct Achievement: Identifiable {
        let id = UUID(), title: String, isDone: Bool
    }

    private var achievements: [Achievement] {
        var a: [Achievement] = []
        // Numerische Erfolge
        [1,5,10,25,50,100,200,400].forEach { n in
            a.append(.init(title: "\(n) gesammelt", isDone: collectedCount >= n))
        }
        // Prozent‑Erfolge
        [0.25,0.50,0.75,1.00].forEach { th in
            let p = Int(th * 100)
            a.append(.init(title: "\(p)% erreicht", isDone: percent >= th))
        }
        // Länder‑Komplett‑Erfolge
        data.allCountries.forEach { c in
            let codes = Set(c.regions.map(\.code))
            a.append(.init(title: "\(c.name) komplett", isDone: codes.isSubset(of: collectedCodes)))
        }
        return a
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Prozent‑Anzeige
                    Text("\(Int(percent * 100)) % gesammelt")
                        .font(.title2).bold()

                    // Fortschrittsbalken
                    ProgressView(value: percent)
                        .progressViewStyle(.linear)
                        .frame(height: 4)
                        .padding(.horizontal)

                    // Absoluter Zähler
                    Text("\(collectedCount) von \(totalCount) Kennzeichen")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    // Achievements‑Grid
                    LazyVGrid(
                        columns: [ GridItem(.flexible()), GridItem(.flexible()) ],
                        spacing: 16
                    ) {
                        ForEach(achievements) { ach in
                            VStack(spacing: 8) {
                                Image(
                                    systemName: ach.isDone
                                        ? "checkmark.seal.fill"
                                        : "seal"
                                )
                                .font(.system(size: 32))
                                .foregroundColor(ach.isDone ? .green : .gray)
                                Text(ach.title)
                                    .font(.subheadline)
                                    .multilineTextAlignment(.center)
                                    .foregroundColor(.primary)
                            }
                            .frame(maxWidth: .infinity, minHeight: 120)
                            .background(.ultraThinMaterial)
                            .cornerRadius(8)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("Statistik")
        }
    }
}

struct StatsView_Previews: PreviewProvider {
    static var previews: some View {
        StatsView()
            .preferredColorScheme(.light)
        StatsView()
            .preferredColorScheme(.dark)
    }
}
