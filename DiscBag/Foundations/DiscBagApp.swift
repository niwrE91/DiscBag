import SwiftUI

@main
struct DiscBagApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Bag", systemImage: "duffle.bag.fill") {
                    ListView()
                }
                Tab("Analytics", systemImage: "opticaldisc.fill") {
                    AnalyticsView()
                }
            }
            .tint(.green)
        }
    }
}
