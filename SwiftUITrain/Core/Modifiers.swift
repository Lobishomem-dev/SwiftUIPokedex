//
//  Modifiers.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 20/11/25.
//

import SwiftUI

struct PokemonBodyText: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.custom("PokemonGb", size: 15))
            .foregroundColor(.black)
    }
}

extension View {
    func pokemonBodyText() -> some View {
        self.modifier(PokemonBodyText())
    }
}
