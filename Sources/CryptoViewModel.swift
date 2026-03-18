import SwiftUI
import Combine

class CryptoViewModel: ObservableObject {
    @Published var cryptos: [Crypto] = []
    @Published var lastUpdate: String = "--"
    @Published var isLoading = false
    
    private var timer: Timer?
    
    init() {
        refresh()
        // 每 30 秒自动刷新
        timer = Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { [weak self] _ in
            self?.refresh()
        }
    }
    
    deinit {
        timer?.invalidate()
    }
    
    func refresh() {
        guard !isLoading else { return }
        isLoading = true
        
        Task {
            do {
                let fetchedCryptos = try await fetchCryptos()
                await MainActor.run {
                    self.cryptos = fetchedCryptos
                    let formatter = DateFormatter()
                    formatter.timeStyle = .short
                    self.lastUpdate = formatter.string(from: Date())
                    self.isLoading = false
                }
            } catch {
                print("Error fetching cryptos: \(error)")
                await MainActor.run {
                    self.isLoading = false
                }
            }
        }
    }
    
    private func fetchCryptos() async throws -> [Crypto] {
        let urlString = "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=10&page=1&sparkline=false"
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        let cryptos = try JSONDecoder().decode([Crypto].self, from: data)
        return cryptos
    }
}

struct Crypto: Codable, Identifiable {
    let id: String
    let symbol: String
    let name: String
    let image: String
    let currentPrice: Double
    let priceChangePercentage24h: Double
    
    enum CodingKeys: String, CodingKey {
        case id, symbol, name, image
        case currentPrice = "current_price"
        case priceChangePercentage24h = "price_change_percentage_24h"
    }
}
