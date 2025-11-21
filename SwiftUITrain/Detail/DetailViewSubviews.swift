//
//  DetailViewSubviews.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 07/11/25.
//

import Foundation
import SwiftUI

extension DetailView {
    var flavorAndImageView: some View {
        return VStack {
            Text(pokemon.name?.capitalized ?? "").font(.largeTitle).foregroundColor(Color.black).multilineTextAlignment(.center).bold()
            HStack {
                AsyncImage(url: viewModel.imagePath(id: pokemon.id)) { image in
                    image.image?.resizable()
                }
                .frame(width: 200.0, height: 200.0)
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .shadow(color: .black, radius: 10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.white, lineWidth: 4).shadow(color: Color.black, radius: 10)
                )
                VStack {
                    Toggle("Shiny", isOn: $viewModel.isShiny).fontDesign(.serif).font(.system(size: 13))
                    Spacer()
                }
            }
            .padding(.bottom, 20.0)
            .frame(width: 300, height: 200.0)
            
            VStack {
                Text(pokemon.description ?? "")
                    .multilineTextAlignment(.leading)
                    .padding([.top, .leading, .bottom], 10.0)
                    .background(Color(hue: 0.624, saturation: 0.4, brightness: 0.907, opacity: 0.509))
                    .pokemonBodyText()
            }
            .clipShape(RoundedRectangle(cornerRadius: 15))
            .overlay(RoundedRectangle(cornerRadius: 15).strokeBorder(style: StrokeStyle(lineWidth: 2)))
            .padding(.horizontal, 12.0)
            Spacer()
            PokemonDetails
            Spacer()
        }
        .containerRelativeFrame(.horizontal) { length, axis in
            length }
        .background(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
    }
    
    var PokemonDetails: some View {
            List {
                Section("Detalles") {
                    HStack {
                        Text("# Pokedex")
                        Spacer()
                        Text("\(pokemon.id)")
                    }
                    HStack {
                        Text("Altura")
                        Spacer()
                        Text(getHeight(height: pokemon.height))
                    }
                    HStack {
                        Text("Peso")
                        Spacer()
                        Text(getWeight(weight: pokemon.weight))
                    }
                }
                .pokemonBodyText()
                .listRowBackground(Color(hue: 0.624, saturation: 0.4, brightness: 0.907, opacity: 0.509))
                Section("Habilidades") {
                    ForEach(pokemon.abilities ?? []) { ability in
                        AbilityCellStyle(ability: ability)
                    }
                }
                .listRowBackground(Color(hue: 0.624, saturation: 0.4, brightness: 0.907, opacity: 0.509))
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Object Details")
    }
    

    
    func getHeight(height: Int?) -> String {
        guard let height = height else {
            return "0m"
        }
        let normalMetters = Double(height) / 10
        return "\(normalMetters)m"
    }
    
    func getWeight(weight: Int?) -> String {
        guard let weight = weight else {
            return "0kg"
        }
        let normalKg = Double(weight) / 10

        return "\(normalKg)kg"
    }
}

struct AbilityCellStyle: View {
    @State var showingAlert = false

    var ability: Abilitie
    
   var body: some View {
       HStack {
           Text(ability.ability?.name ?? "")
               .pokemonBodyText()
           Spacer()
           Button("?") {
               showingAlert = true
           }
           .alert(ability.ability?.description ?? "", isPresented: $showingAlert) {
               Button("OK", role: .cancel) {
                   showingAlert = false
               }
           }
       }
    }
}


