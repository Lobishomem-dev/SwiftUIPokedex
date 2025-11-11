//
//  DetailViewEntity.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 05/11/25.
//

import Foundation

struct Pokemon: Codable, Identifiable {
    var abilities: [Abilitie]?
    let base_experience: Int?
    let cries: Cries?
    let forms: [Form]?
    let height: Int?
    let id: Int
    let is_default: Bool?
    let location_area_encounters: String?
    let name: String?
    let order: Int?
    let stats: [Stats]?
    var species: Species?
    var types: [PokemonTypes]
    let weight: Int?
    var description: String?
}
struct PokemonTypes: Codable, Identifiable {
    let id: Int
    var type: PokemonType
    var url: String?
    
    enum CodingKeys: String, CodingKey {
        case id = "slot"
        case type
        case url
    }
}
struct PokemonType: Codable {
    let name: String
    let url: String?
    var id: Int?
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

struct Species: Codable {
    let name: String?
    let descriptions: [ApiFlavorType]?
    let captureRate: Int?
    let varieties: [PokemonVarieties]?
    
    enum CodingKeys: String, CodingKey {
        case name
        case descriptions = "flavor_text_entries"
        case captureRate = "capture_rate"
        case varieties
    }
}

struct PokemonVarieties: Codable {
    let isDefault: Bool?
    let form: Form?
    
    enum CodingKeys: String, CodingKey {
        case isDefault = "is_default"
        case form = "pokemon"
    }
}

struct ApiFlavorType: Codable {
    let text: String?
    let language: ApiLenguageType?
    
    enum CodingKeys: String, CodingKey {
        case text = "flavor_text"
        case language
    }
}

struct ApiLenguageType: Codable {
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
struct Abilitie: Codable, Identifiable {
    var ability: Ability?
    let isHidden: Bool?
    let id: Int?
    
    enum CodingKeys: String, CodingKey {
        case ability
        case isHidden = "is_hidden"
        case id = "slot"
    }
}
struct Ability: Codable {
    var name: String?
    var description: String?
    let url: String?
    let names: [AbilityNames]?
    let descriptions: [ApiFlavorType]?
    
    enum CodingKeys: String, CodingKey {
        case name
        case descriptions = "flavor_text_entries"
        case url
        case names
    }
}

struct AbilityNames: Codable {
    let language: ApiLenguageType?
    let name: String?
}

struct TypesInformation : Codable {
    let sprites: TypesSprites
    let damageRelations: DamageRelations?
    
    enum CodingKeys: String, CodingKey {
        case sprites
        case damageRelations = "damage_relations"
    }
}

struct TypesSprites: Codable {
    let lastGen: LastestGenerationSprites
    
    enum CodingKeys: String, CodingKey {
        case lastGen = "generation-vii"
    }
}

struct LastestGenerationSprites: Codable {
    let letsGo: LetsGOSprites
    
    enum CodingKeys: String, CodingKey {
        case letsGo = "lets-go-pikachu-lets-go-eevee"
    }
}
struct LetsGOSprites: Codable {
    let url: String?
    
    enum CodingKeys: String, CodingKey {
        case url = "name_icon"
    }
}

struct DamageRelations: Codable {
    let dobleDamageFrom: [PokemonType]?
    let dobleDamageTo: [PokemonType]?
    let halfDamageFrom: [PokemonType]?
    let halfDamageTo: [PokemonType]?
    let noDamageFrom: [PokemonType]?
    let noDamageTo: [PokemonType]?
    
    enum CodingKeys: String, CodingKey {
        case dobleDamageFrom = "double_damage_from"
        case dobleDamageTo = "double_damage_to"
        case halfDamageFrom = "half_damage_from"
        case halfDamageTo = "half_damage_to"
        case noDamageFrom = "no_damage_from"
        case noDamageTo = "no_damage_to"
    }
}
