//
//  ListView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 03/11/25.
//

import SwiftUI

struct ListView: View {
    @StateObject private var viewModel = ListViewModel()
    var body: some View {
        VStack {
            Spacer()
                .frame(height: 60.0)
            List(viewModel.pokemonList) { poke in
                ListCellView(poke: poke)
            }
            .background(Color.red)
            .task {
                await viewModel.retrieveData()
            }
            
        }
    }
}


struct ListCellView: View {
    @StateObject private var viewModel = ListViewModel()
    var poke: PokemonEntry
    var body: some View {
        NavigationLink(value: Destination.detail(id: poke.id ?? 1)) {
            HStack() {
                Text(poke.specie?.name?.capitalized ?? "Pokemon")
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20.0)
            }
        }
    }
    
}


#Preview {
    ListView()
}
