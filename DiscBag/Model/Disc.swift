import Foundation

struct Disc: Identifiable {
    let name: String
    let type: DiscType
    let speed: Int = .random(in: 1...13)
    let glide: Int = .random(in: 1...7)
    let turn: Int = .random(in: -5...0)
    let fade: Int = .random(in: 1...5)
    let id = UUID()
}

enum DiscType: String, CaseIterable, Identifiable {
    case putter
    case midrange
    case fairwaydriver
    case distancedriver

    var id: Self { self }

    var title: String {
        switch self {
        case .putter: "Putter"
        case .midrange: "Midrange"
        case .fairwaydriver: "Fairway Driver"
        case .distancedriver: "Distance Driver"
        }
    }
}
