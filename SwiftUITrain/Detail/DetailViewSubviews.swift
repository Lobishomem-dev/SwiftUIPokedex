//
//  DetailViewSubviews.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 07/11/25.
//

import Foundation
import SwiftUI

extension DetailView {
    
    var stadisticsView: some View {
        VStack {
            List {
                Section("Estadisticas base") {
                    HStack {
                        Text("HP")
                        Spacer()
                        Text("\(pokemon.stats?[0].base_stat ?? 0)")
                    }
                    HStack {
                        Text("Ataque")
                        Spacer()
                        Text("\(pokemon.stats?[1].base_stat ?? 0)")
                    }
                    HStack {
                        Text("Ataque especial")
                        Spacer()
                        Text("\(pokemon.stats?[2].base_stat ?? 0)")
                    }
                    HStack {
                        Text("Defensa")
                        Spacer()
                        Text("\(pokemon.stats?[3].base_stat ?? 0)")
                    }
                    HStack {
                        Text("Defensa especial")
                        Spacer()
                        Text("\(pokemon.stats?[4].base_stat ?? 0)")
                    }
                    HStack {
                        Text("Velocidad")
                        Spacer()
                        Text("\(pokemon.stats?[5].base_stat ?? 0)")
                    }
                }
                .listRowBackground(Color(hue: 0.624, saturation: 0.4, brightness: 0.907, opacity: 0.509))
            }
            .pokemonBodyText()
            .scrollContentBackground(.hidden)
            stadisticsChart
            Spacer()
        }
        
    }
    
    var stadisticsChart : some View {
        ChartView(chartData:[
            RadarChartDataPoint(category: "Ataque", value: getPercentaje(value: pokemon.stats?[1].base_stat)),
            RadarChartDataPoint(category: "Ataque Especial",value: getPercentaje(value: pokemon.stats?[2].base_stat)),
            RadarChartDataPoint(category: "Defensa", value: getPercentaje(value: pokemon.stats?[3].base_stat)),
            RadarChartDataPoint(category: "Defensa Especial", value: getPercentaje(value: pokemon.stats?[4].base_stat)),
            RadarChartDataPoint(category: "Velocidad", value: getPercentaje(value: pokemon.stats?[5].base_stat)),
            RadarChartDataPoint(category: "HP", value: getPercentaje(value: pokemon.stats?[0].base_stat))
        ] )
    }

    
    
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


