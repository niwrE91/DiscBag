import SwiftUI

struct DiscSection: Identifiable {
    let type: DiscType
    let discs: [Disc]
    var id: DiscType { type }
}

struct DiscListView: View {
    private let sections: [DiscSection]
    
    init(discs: [Disc]) {
        let grouped = Dictionary(grouping: discs, by: \.type)
        sections = DiscType.allCases.compactMap { type in
            grouped[type].map { DiscSection(type: type, discs: $0) }
        }
    }
    
    var body: some View {
        List {
            ForEach(sections) { section in
                Section(section.type.title) {
                    ForEach(section.discs) { disc in
                        DiscListItemView(discName: disc.name, speed: disc.speed, glide: disc.glide, turn: disc.turn, fade: disc.fade)
                            .padding()
                    }
                }
            }
        }
    }
}

#Preview {
    DiscListView(discs: [Disc(name: "Destroyer", type: .distancedriver),
                         Disc(name: "P2", type: .putter),
                         Disc(name: "Zone", type: .putter),
                         Disc(name: "FD1", type: .fairwaydriver)])
}
