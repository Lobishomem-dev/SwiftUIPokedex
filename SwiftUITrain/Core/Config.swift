//
//  Config.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 05/11/25.
//

import Foundation

class AppConfig: Codable, ObservableObject {
    var config: Config?
    
    init() {
        guard let path = Bundle.main.path(forResource: "config", ofType: "json"),
           let data = try? Data(contentsOf: URL(fileURLWithPath: path), options: .mappedIfSafe),
           let config = try? JSONDecoder().decode(Config.self, from: data) else {
            return
        }
        self.config = config
    }
}

struct Config: Codable {
    var host: String
    var logoURL: String
    var boxSpritURL: String
    var frontImageRegular: String
    var frontImageShiny: String
    var endpoints: EndPoints
}

struct EndPoints: Codable {
    var list: String
    var detail: String
    var aditionalData: String
    var typesInfo: String
    var abilities: String
}
