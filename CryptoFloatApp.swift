import SwiftUI

@main
struct CryptoFloatApp: App {
    var body: some Scene {
        MenuBarExtra("Crypto Float", systemImage: "bitcoinsign.circle") {
            ContentView()
                .frame(width: 300, height: 400)
        }
        .menuBarExtraStyle(.window)
    }
}
