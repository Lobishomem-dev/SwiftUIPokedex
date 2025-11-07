//
//  DetailView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 04/11/25.
//

import SwiftUI

struct DetailView: View {
    @StateObject var viewModel = DetailViewModel()
    @State var id: Int
    @State var pokemon: Pokemon?
    @State  var isShiny = false
    init(id: Int) {
        self.id = id
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView {
                        flavorAndImageView
                            .tabItem {
                                Label("Detail", systemImage: "1.square.fill")
                            }

                        Text("Types")
                            .tabItem {
                                Label("Types", systemImage: "2.square.fill")
                            }
                    }
        }.task {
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
