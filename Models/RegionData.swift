import Foundation
import Combine

class RegionData: ObservableObject {
    static let shared = RegionData()

    @Published var allCountries: [Country] = []
    @Published var regions:      [Region] = []
    @Published var collectedCodes: Set<String> = []

    private var cancellable: AnyCancellable?

    private init() {
        loadData()
        loadCollected()
        // Abonniere UserDefaults‑Changes
        cancellable = NotificationCenter.default
            .publisher(for: UserDefaults.didChangeNotification)
            .sink { [weak self] _ in
                self?.loadCollected()
            }
    }

    private func loadData() {
        let countryFiles = ["germany", "austria", "switzerland", "france"]
        var countries: [Country] = []
        for file in countryFiles {
            if let url = Bundle.main.url(forResource: file, withExtension: "json"),
               let data = try? Data(contentsOf: url),
               let country = try? JSONDecoder().decode(Country.self, from: data) {
                countries.append(country)
            }
        }
        self.allCountries = countries
        self.regions      = countries.flatMap(\.regions)
    }

    /// Liest aus UserDefaults alle gesammelten Codes neu ein
    func loadCollected() {
        let defaults = UserDefaults.standard
        let codes = regions.map(\.code).filter { defaults.bool(forKey: $0) }
        DispatchQueue.main.async {
            self.collectedCodes = Set(codes)
        }
    }

    /// Hilfsmethode für HomeView: speichere und feuere Notification
    func log(code: String) {
        UserDefaults.standard.set(true, forKey: code)
        // die Notification löst loadCollected() aus
        NotificationCenter.default.post(
            name: UserDefaults.didChangeNotification,
            object: nil
        )
    }
}
