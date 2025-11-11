//
//  DetailViewModel.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 05/11/25.
//

import Foundation
import SwiftUICore
import AVKit

@MainActor
final class DetailViewModel: ObservableObject {
    var config: Config
    let networker: AppNetworker
    
    static let shared = DetailViewModel()
    private init(){
        guard let config = AppConfig().config else {
            fatalError("Config not found")
        }
        self.config = config
        self.networker = AppNetworker.shared
    }
    
    @Published var isShiny = false
    
    func retrievePokemon(id: Int) async -> Pokemon? {
        let pokemon = try? await networker.makeCall(for: Pokemon.self, optionalData: id)

        
        guard var poke = pokemon else { return nil }
        let specie = await retrievePokemonSpecie(id: id)
        poke.description = getDescriptionFromSpecie(for: specie)
        poke.species = specie
        let types = await getTypeInformation(pokemon: poke)
        poke.types = types
        var newAbilities: [Abilitie] = []
        for ability in poke.abilities ?? [] {
            let abilityInfo = await retrievePokemonAbility(id: getIdFromUrl(separator: "ability/" ,_: ability.ability?.url))
            var newAbility = ability
            newAbility.ability?.name = getSpanishAbilityName(for: abilityInfo)
            newAbility.ability?.description = getSpanishDescriptionForAbility(for: abilityInfo)
            newAbilities.append(newAbility)
        }
        poke.abilities = newAbilities
        
        return poke
    }
    
    func retrievePokemonSpecie(id: Int) async -> Species? {
        return try? await networker.makeCall(for: Species.self, optionalData: id)
    }
    
    func retrievePokemonAbility(id: Int) async -> Ability? {
        return try? await networker.makeCall(for: Ability.self, optionalData: id)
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
    
    func getSpanishAbilityName(for ability: Ability?) -> String? {
        if let name = ability?.names?.first(where: { $0.language?.name == "es" })?.name {
            return name
        } else if let enName = ability?.names?.first(where: { $0.language?.name == "en" })?.name {
            return enName
        } else {
            return nil
        }
    }
    
    func getSpanishDescriptionForAbility(for ability: Ability?) -> String? {
        if let desc = ability?.descriptions?.first(where: { $0.language?.name == "es" })?.text {
            return desc
        } else if let enDesc = ability?.descriptions?.first(where: { $0.language?.name == "en" })?.text {
            return enDesc
        } else {
            return nil
        }
    }
    
    func getTypeInformation(pokemon: Pokemon) async -> [PokemonTypes] {
        var newTypes: [PokemonTypes] = []
        for type in pokemon.types {
            var typedesc = type
            typedesc.type.id = getTypeID(for: typedesc.type.name)
            let info = await retrieveTypeInfo(id: typedesc.type.id ?? 1)
            let newType = PokemonTypes(id: type.id, type: typedesc.type, url: info?.sprites.lastGen.letsGo.url)
            newTypes.append(newType)
        }
        return newTypes
    }
    
    func retrieveTypeInfo(id: Int) async -> TypesInformation? {
        return try? await networker.makeCall(for: TypesInformation.self, optionalData: id)
    }
    
    func imagePath(id: Int) -> URL? {
        if isShiny {
            return URL(string: config.frontImageShiny.replacingOccurrences(of: "$", with: String(id)))
        } else {
            return URL(string:config.frontImageRegular.replacingOccurrences(of: "$", with: String(id )))
        }
    }
    
    func getIdFromUrl(separator: String ,_ url: String?) -> Int {
        guard let url = url else { return 0 }
        let id = url.split(separator: separator).last?.replacingOccurrences(of: "/", with: "") ?? ""
        let idInt = Int(id) ?? 0
        return idInt
    }

}
