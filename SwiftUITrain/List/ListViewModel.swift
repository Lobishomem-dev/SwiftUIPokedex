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
    
    init(){
        self.networker = AppNetworker.shared
    }
    @Published var pokemonList: [PokemonEntry] = []
    
    func retrieveData() async {
        guard let dex = try? await networker.makeCall(for: PokedexList.self),
              let list = dex.entries else { return }
        DispatchQueue.main.async {
            self.pokemonList = list
        }
    }
}
