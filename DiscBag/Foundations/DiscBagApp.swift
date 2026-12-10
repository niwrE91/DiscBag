import SwiftUI

@main
struct DiscBagApp: App {
    @State var array: [Disc] = [Disc(name: "Destroyer", type: .distancedriver), Disc(name: "Zone", type: .putter), Disc(name: "P2", type: .putter), Disc(name: "Pyro", type: .midrange)]
    
    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Bag", systemImage: "duffle.bag.fill") {
                    DiscListView(discs: array)
                }
                Tab("Analytics", systemImage: "opticaldisc.fill") {
                    AnalyticsView()
                }
            }
            .tint(.green)
        }
    }
}
