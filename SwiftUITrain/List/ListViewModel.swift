//
//  ListViewModel.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 04/11/25.
//

import Foundation
import SwiftUICore

@MainActor
final class ListViewModel: ObservableObject {
    let networker: AppNetworker
    @Published var pokemonList: [PokemonEntry] = []

    
    init(){
        self.networker = AppNetworker.shared
    }
    
    func retrieveData() async {
        guard let dex = try? await networker.makeCall(for: PokedexList.self),
              let list = dex.entries else { return }
        DispatchQueue.main.async {
            self.pokemonList = list
        }
    }
    
    func getImageURL(name: String?) -> URL {
        return networker.getUrlForBoxImage(name: name)
    }
    
    func filteredPokemonList(searchText: String) -> [PokemonEntry] {
        if searchText == "" {
            return pokemonList
        }
        return pokemonList.filter({ if $0.specie?.name != nil, $0.specie?.name.lowercased().contains(searchText.lowercased()) ?? false {
            return true
        }
            else {
            return false
            }  })
    }
}
