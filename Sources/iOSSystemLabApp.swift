import SwiftUI

@main
struct iOSSystemLabApp: App {
    @State private var isReady = false

    var body: some Scene {
        WindowGroup {
            DashboardView()
                .preferredColorScheme(.dark)
                .tint(Color(red: 0.35, green: 0.55, blue: 1.0))
                .onAppear {
                    isReady = true
                }
        }
    }
}
