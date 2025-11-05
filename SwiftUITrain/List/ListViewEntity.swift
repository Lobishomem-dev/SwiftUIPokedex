//
//  ListViewEntity.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 04/11/25.
//

import Foundation

struct PokedexList: Codable {
    let id: Int?
    let entries: [PokemonEntry]?
    
    enum CodingKeys: String, CodingKey {
        case id
        case entries = "pokemon_entries"
    }
}

struct PokemonEntry: Codable, Identifiable {
    let id: Int?
    let specie: PokemonSpecie?
    
    enum CodingKeys: String, CodingKey {
        case id = "entry_number"
        case specie = "pokemon_species"
    }
}

struct PokemonSpecie: Codable {
    let name: String?
}
