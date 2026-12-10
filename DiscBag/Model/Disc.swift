import Foundation

struct Disc: Identifiable {
    let name: String
    let speed: Int = .random(in: 1...13)
    let glide: Int = .random(in: 1...7)
    let turn: Int = .random(in: -5...0)
    let fade: Int = .random(in: 1...5)
    let id = UUID()
}
