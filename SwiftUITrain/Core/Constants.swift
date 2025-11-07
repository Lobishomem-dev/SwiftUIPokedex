//
//  Constants.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 07/11/25.
//

import SwiftUI

enum CustomFont: String, CaseIterable {
    case body = "PokemonGb"
    case titleSolid = "Pokemon Solid"
    case titleHollow = "Pokemon Hollow"

    func font(size: CGFloat) -> Font {
        if let customUIFont = UIFont(name: self.rawValue, size: size) {
            return Font(customUIFont)
        } else {
            return .system(size: size)
        }
    }
}
