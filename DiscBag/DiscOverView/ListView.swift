import SwiftUI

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
