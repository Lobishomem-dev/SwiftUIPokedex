//
//  DetailView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 04/11/25.
//

import SwiftUI

struct DetailView: View {
    @StateObject private var viewModel = DetailViewModel()
    @State var id: Int
    @State var pokemon: Pokemon?
    @State private var isShiny = false
    
    init(id: Int) {
        self.id = id
    }
    
    var body: some View {
        VStack {
            Text(pokemon?.name?.capitalized ?? "").font(.largeTitle).foregroundColor(Color.black).multilineTextAlignment(.center).bold().padding(0.0)
            HStack {
                AsyncImage(url: URL(string: imagePath() ?? "")) { image in
                    image.image?.resizable()
                }
                .frame(width: 200.0, height: 200.0)
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .shadow(color: .black, radius: 10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white, lineWidth: 4).shadow(color: Color.black, radius: 10)
                            )
                VStack {
                    Toggle("Shiny", isOn: $isShiny).fontDesign(.serif).font(.system(size: 13))
                    Spacer()
                }
            }
            .frame(width: 300, height: 200.0)
            
            VStack {
                Text(pokemon?.description ?? "")
                    .padding(.all, 20.0)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .overlay(RoundedRectangle(cornerRadius: 15).strokeBorder(style: StrokeStyle(lineWidth: 2)))
                    .background(Color(hue: 0.624, saturation: 0.4, brightness: 0.907, opacity: 0.509))
                    .font(.custom("PokemonGb", size: 15))
                    .containerRelativeFrame(.horizontal) { length, axis in
                        length * 0.9
                    }
            }
            Spacer()
            
        }
        .containerRelativeFrame(.horizontal) { length, axis in
            length
                        }
        .background(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
        .task {
            await get()
        }
    }
    
    func get() async {
        self.pokemon = await viewModel.retrievePokemon(id: id)

    }
    func imagePath() -> String? {
        if isShiny {
            return pokemon?.sprites?.other?.officialArtwork?.front_shiny
        } else {
            return pokemon?.sprites?.other?.officialArtwork?.front_default
        }
    }
}

#Preview {
    DetailView(id: 1025)
}
