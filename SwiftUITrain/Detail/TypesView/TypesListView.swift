//
//  TypesListView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 10/11/25.
//

import SwiftUI

struct TypesListView: View {
    var types: [PokemonTypes]?
    var body: some View {
        VStack {
            StrokeText(text: "Tipos", width: 3, color: .black)
                .font(CustomFont.titleSolid.font(size: 25))
                .shadow(color: Color.black,radius: 3)
                .foregroundStyle(.white)
            List(types ?? []) { type in
                HStack {
                    Spacer()
                    AsyncImage(url: URL(string: type.url ?? "")) { image in
                        image.image?.resizable()
                        
                    }.frame(width: 150, height: 50)
                    Spacer()
                }
                .listRowBackground(Capsule().fill(Color(hue: 0.602, saturation: 0.245, brightness: 0.859)))
            }
            
            .scrollContentBackground(.hidden)
        }
    }
}

#Preview {
    TypesListView(types: [PokemonTypes(id: 1, type: PokemonType(name: "grass", url: nil, id: 12), url: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/types/generation-vii/lets-go-pikachu-lets-go-eevee/12.png"),
                         PokemonTypes(id: 2, type: PokemonType(name: "normal", url: nil), url: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/types/generation-vii/lets-go-pikachu-lets-go-eevee/1.png")])
}
