import SwiftUI
struct Disc: Identifiable {
    let name: String
    let speed: Int = .random(in: 1...13)
    let glide: Int = .random(in: 1...7)
    let turn: Int = .random(in: -5...0)
    let fade: Int = .random(in: 1...5)
    let id = UUID()
}

struct ListView: View {
    
    @State var array: [Disc] = [Disc(name: "Destroyer"), Disc(name: "Zone"), Disc(name: "P2"), Disc(name: "Pyro")]
    
    var body: some View {
        List() {
            ForEach(array) { disc in
                DiscListItemView(discName: disc.name, speed: disc.speed, glide: disc.glide, turn: disc.turn, fade: disc.fade)
                    .padding()
            }
            .onDelete(perform: { offset in
                array.remove(atOffsets: offset)
            })
        }
    }
}

#Preview {
    ListView()
}
