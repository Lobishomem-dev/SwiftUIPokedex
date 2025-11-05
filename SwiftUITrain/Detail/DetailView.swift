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
    @State var imagePath: String?
    
    init(id: Int) {
        self.id = id
    }
    
    var body: some View {
        VStack(alignment: .center) {
            Text(pokemon?.name.capitalized ?? "").font(.largeTitle).foregroundColor(Color.black).multilineTextAlignment(.center).bold()
            HStack {
                AsyncImage(url: URL(string: imagePath ?? "")) { image in
                    image.image?.resizable()
                }
                .frame(width: 200.0, height: 200.0)
                .clipShape(Circle())
                .overlay(Circle().strokeBorder(style: StrokeStyle(lineWidth: 2)))
                VStack {
                    Button("Play") {
                        viewModel.playDefaultCrie(cry: pokemon?.cries?.legacy ?? "")
                    }
                    Spacer()
                }
            }
            .frame(width: 300, height: 200.0)

            Spacer()
                .frame(height: 50.0)
            Text(pokemon?.description ?? "")
                .background(Color.gray.opacity(0.1))
                .padding(.horizontal, 20)
                
            Spacer()
            
        }.task {
            await get()
        }
    }
    
    func get() async {
        self.pokemon = await viewModel.retrievePokemon(id: id)
        self.imagePath = pokemon?.sprites?.other?.officialArtwork?.front_default
    }
}

#Preview {
    DetailView(id: 5)
}
