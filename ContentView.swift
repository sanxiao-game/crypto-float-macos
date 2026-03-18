import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CryptoViewModel()
    @State private var opacity: Double = 0.9
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text("💰 加密货币")
                    .font(.headline)
                Spacer()
                Button(action: {
                    viewModel.refresh()
                }) {
                    Image(systemName: "arrow.clockwise")
                }
                .buttonStyle(.plain)
            }
            .padding()
            .background(Color(NSColor.windowBackgroundColor))
            
            Divider()
            
            // Price List
            ScrollView {
                LazyVStack(spacing: 8) {
                    ForEach(viewModel.cryptos) { crypto in
                        CryptoRowView(crypto: crypto)
                    }
                }
                .padding()
            }
            
            Divider()
            
            // Opacity Slider
            VStack(spacing: 8) {
                HStack {
                    Text("透明度")
                        .font(.caption)
                    Slider(value: $opacity, in: 0.3...1.0)
                        .frame(width: 150)
                    Text("\(Int(opacity * 100))%")
                        .font(.caption)
                        .frame(width: 40)
                }
                .padding(.horizontal)
                
                Text("最后更新: \(viewModel.lastUpdate)")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .padding(.vertical, 8)
            .background(Color(NSColor.windowBackgroundColor))
        }
        .opacity(opacity)
        .frame(width: 300)
        .onAppear {
            viewModel.refresh()
        }
    }
}

struct CryptoRowView: View {
    let crypto: Crypto
    
    var body: some View {
        HStack {
            AsyncImage(url: URL(string: crypto.image)) { image in
                image.resizable()
            } placeholder: {
                Circle()
                    .fill(Color.gray.opacity(0.3))
            }
            .frame(width: 32, height: 32)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(crypto.name)
                    .font(.subheadline)
                    .fontWeight(.medium)
                Text(crypto.symbol.uppercased())
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 2) {
                Text("$\(crypto.currentPrice, specifier: "%.2f")")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                HStack(spacing: 2) {
                    Image(systemName: crypto.priceChangePercentage24h >= 0 ? "arrow.up.right" : "arrow.down.right")
                        .font(.caption2)
                    Text("\(abs(crypto.priceChangePercentage24h), specifier: "%.2f")%")
                        .font(.caption2)
                }
                .foregroundColor(crypto.priceChangePercentage24h >= 0 ? .green : .red)
            }
        }
        .padding(8)
        .background(Color(NSColor.controlBackgroundColor))
        .cornerRadius(8)
    }
}
