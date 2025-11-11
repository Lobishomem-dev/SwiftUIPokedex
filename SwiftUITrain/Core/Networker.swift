//
//  Networker.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 04/11/25.
//


import Foundation


enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case fix = "FIX"
    case put = "PUT"
    case delete = "DELETE"
}

enum Endpoint {
    case list
    case detail
}

final class AppNetworker: ObservableObject {
    var session: URLSession
    var config: Config
    static let shared = AppNetworker()
    static let appConfig = AppConfig()
    
    private init() {
        session = URLSession.shared
        guard let config = AppConfig().config else {
            fatalError("Config not found")
        }
        self.config = config
    }
    
    func makeCall<T: Decodable>(for: T.Type, optionalData: Any? = nil) async throws -> T {
        guard let url = enpointForType(type: T.self, optionalData: optionalData) else {
            throw URLError(.badURL)
        }
        let urlRequest = URLRequest(url: url)
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    }
}

extension AppNetworker {
    func enpointForType<T>(type: T, optionalData: Any? = nil) -> URL? {
        switch type {
        case is PokedexList.Type:
            return normalizeURL(config.endpoints.list)
        case is Pokemon.Type:
            return normalizeURL(config.endpoints.detail, with: optionalData)
        case is Species.Type:
            return normalizeURL(config.endpoints.aditionalData, with: optionalData)
        case is TypesInformation.Type:
            return normalizeURL(config.endpoints.typesInfo, with: optionalData)
        case is Ability.Type:
            return normalizeURL(config.endpoints.abilities, with: optionalData)
        default:
            return normalizeURL("")
        }
    }
    
    func normalizeURL(_  endpoint: String, with optionalData: Any? = nil) -> URL? {
        var urlString = config.host + endpoint
        if let optionalData = optionalData as? Int {
            urlString = urlString.replacingOccurrences(of: "$", with: String(optionalData))
        }
        return urlString.toURL()
    }
    
    func getUrlForBoxImage(name: String?) -> URL {
        guard let pokeName = name, let url = URL(string: config.boxSpritURL.replacingOccurrences(of: "$", with: pokeName)) else {
            return URL(string: "")!
        }
        return url
    }
}

extension String {
    func toURL() -> URL? {
        URL(string: self)
    }
}
