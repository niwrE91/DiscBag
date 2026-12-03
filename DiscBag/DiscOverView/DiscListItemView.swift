import SwiftUI

struct DiscListItemView: View {
    let id = UUID()
    var image: Image?
    var discName: String = "Disc Name"
    var speed: Int = 12
    var glide: Int = 5
    var turn: Int = -1
    var fade: Int = 3
    
    var body: some View {
        HStack(alignment: .center) {
            Image(systemName: "opticaldisc")
                .resizable()
                .frame(width: 80, height: 80, alignment: .center)
                .aspectRatio(contentMode: .fit)
            VStack(alignment: .leading) {
                Text(discName)
                    .font(.title)
                HStack {
                    VStack {
                        Text("Speed")
                            .font(.headline)
                        Text("\(speed)")
                    }
                    VStack {
                        Text("Glide")
                            .font(.headline)
                        Text("\(glide)")
                    }
                    VStack {
                        Text("Turn")
                            .font(.headline)
                        Text("\(turn)")
                    }
                    VStack {
                        Text("Fade")
                            .font(.headline)
                        Text("\(fade)")
                    }
                }
            }
        }
    }
}

#Preview {
    DiscListItemView()
}
