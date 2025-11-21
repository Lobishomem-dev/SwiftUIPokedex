//
//  DetailView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 04/11/25.
//

import SwiftUI

struct DetailView: View {
    @StateObject var viewModel = DetailViewModel.shared
    @State var id: Int
    @State var pokemon: Pokemon
    
    init(id: Int) {
        self.id = id
        self.pokemon = Pokemon(abilities: nil, base_experience: nil, cries: nil, forms: nil, height: nil, id: 0, is_default: false, location_area_encounters: nil, name: nil, order: nil, stats: nil, types: [], weight: nil)   
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView {
                flavorAndImageView
                    .tabItem {
                        Label("Detail", systemImage: "1.square.fill")
                    }
                
                StatsView(stats: pokemon.stats)
                    .background(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
                    .tabItem {
                        Label("Estadisticas", systemImage: "2.square.fill")
                            
                    }
                TypesListView(types: pokemon.types)
                    .pokemonBodyText()
                    .background(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
                    .tabItem {
                        Label("Types", systemImage: "2.square.fill")
                    }
                if let varieties = pokemon.species?.varieties, varieties.count > 1 {
                    VarietiesView(backgroundColor: Color(hue: 0.602, saturation: 0.245, brightness: 0.859), varieties: varieties)
                        .background(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
                        .tabItem {
                            Label("Varieties", systemImage: "3.square.fill")
                        }
                }
            }
            .background(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
            .containerRelativeFrame(.horizontal) { length, axis in
                length }
            .task {
                await get()
            }
        }
        .containerRelativeFrame(.horizontal) { length, axis in
            length }
    }
    
    func get() async {
        guard let poke = await viewModel.retrievePokemon(id: id) else { return }
        self.pokemon = poke
    }
    
    
    func getPercentaje(value: Int?) -> Double {
        guard let int = value else { return 0 }
        let mutliplierValue: Double = Double(int)
        return mutliplierValue / 252
        
    }
    
}
struct PopoverContent: View {
    var body: some View {
        NavigationView {
            Text("This is the popover content!")
                .padding()
                .navigationTitle("Popover")
        }
        // Add a frame to control the popover size (optional)
        .frame(minWidth: 300, minHeight: 200)
    }
}

#Preview {
    DetailView(id: 6)
}
