//
//  DetailViewEntity.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 05/11/25.
//

import Foundation

struct Pokemon: Codable {
    let abilities: [Abilitie]?
    let base_experience: Int?
    let cries: Cries?
    let forms: [Form]?
    let height: Int?
    let id: Int?
    let is_default: Bool?
    let location_area_encounters: String?
    let name: String?
    let order: Int?
    let sprites: Sprites?
    let stats: [Stats]?
    let types: [PokemonType]
    let weight: Int?
    var description: String?
}
struct PokemonTypes: Codable {
    let slot: Int?
    let type: PokemonType?
}
struct PokemonType: Codable {
    let name: String?
    let url: String?
}
struct Stats: Codable {
    let base_stat: Int?
    let effort: Int?
    let stat: Stat?
}

struct Stat: Codable {
    let name: String?
    let url: String?
}
struct Sprites: Codable {
    let back_default: String?
    let back_female: String?
    let back_shiny: String?
    let back_shiny_female: String?
    let front_default: String?
    let front_female: String?
    let front_shiny: String?
    let front_shiny_female: String?
    let other: Other?
}

struct Icons: Codable {
    let front_default: String?
    let front_female: String?
}

struct Other: Codable {
    let dreamWorld: Dream_world?
    let home: Home?
    let officialArtwork: OfficialArtwork?
    let showdown: Showdown?
    
    enum CodingKeys: String, CodingKey {
        case dreamWorld = "dream_world"
        case home
        case officialArtwork = "official-artwork"
        case showdown
    }
}

struct Showdown: Codable {
    let back_default: String?
    let back_female: String?
    let back_shiny: String?
    let back_shiny_female: String?
    let front_default: String?
    let front_female: String?
    let front_shiny: String?
    let front_shiny_female: String?
}
struct OfficialArtwork: Codable {
    let front_default: String?
    let front_shiny: String?
}
struct Home: Codable {
    let front_default: String?
    let front_female: String?
    let front_shiny: String?
    let front_shiny_female: String?
}
struct Dream_world: Codable {
    let front_default: String?
    let front_female: String?
}
struct Species: Codable {
    let name: String?
    let descriptions: [PokemonDescription]?
    
    enum CodingKeys: String, CodingKey {
        case name
        case descriptions = "flavor_text_entries"
    }
}

struct PokemonDescription: Codable {
    let text: String?
    let language: FlavorLanguage?
    
    enum CodingKeys: String, CodingKey {
        case text = "flavor_text"
        case language
    }
}

struct FlavorLanguage: Codable {
    let name: String?
}

struct Generation: Codable {
    let name: String?
    let url: String?
}

struct Form: Codable {
    let name: String?
    let url: String?
}
struct Cries: Codable {
    let latest: String?
    let legacy: String?
}
struct Abilitie: Codable {
    let ability: Ability?
    let is_hidden: Bool?
    let slot: Int?
}
struct Ability: Codable {
    let name: String?
    let url: String?
}
