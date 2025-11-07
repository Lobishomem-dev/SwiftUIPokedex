//
//  DetailViewModel.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 05/11/25.
//

import Foundation
import SwiftUICore
import AVKit


enum DetailSelections: String, CaseIterable {
    case detail
    case types
}

@MainActor
final class DetailViewModel: ObservableObject {
    @Published var selectionMenu: DetailSelections = .detail
    let networker: AppNetworker
    init(){
        self.networker = AppNetworker.shared
    }

    func retrievePokemon(id: Int) async -> Pokemon? {
        var pokemon = try? await networker.makeCall(for: Pokemon.self, optionalData: id)
        let specie = await retrievePokemonSpecie(id: id)
        pokemon?.description = getDescriptionFromSpecie(for: specie)
        return pokemon
    }
    
    func retrievePokemonSpecie(id: Int) async -> Species? {
        return try? await networker.makeCall(for: Species.self, optionalData: id)
    }
    
    func getDescriptionFromSpecie(for specie: Species?) -> String? {
        if let description = specie?.descriptions?.first(where: { $0.language?.name == "es" })?.text {
            return description
        } else if let enDescription = specie?.descriptions?.first(where: { $0.language?.name == "en" })?.text {
            return enDescription
        } else {
            return nil
        }
    }
    
}
