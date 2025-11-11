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
    @State var pokemon: Pokemon?
    init(id: Int) {
        self.id = id
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView {
                flavorAndImageView
                    .tabItem {
                        Label("Detail", systemImage: "1.square.fill")
                    }
                
                TypesListView(types: pokemon?.types)
                    .background(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
                    .tabItem {
                        Label("Types", systemImage: "2.square.fill")
                    }
                if let varieties = pokemon?.species?.varieties, varieties.count > 1 {
                    VarietiesView(backgroundColor: Color(hue: 0.602, saturation: 0.245, brightness: 0.859), varieties: varieties)
                        .background(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
                        .tabItem {
                            Label("Varieties", systemImage: "3.square.fill")
                        }
                }
                Text("Stats")
                    .background(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
                    .tabItem {
                        Label("Stats", systemImage: "3.square.fill")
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
        self.pokemon = await viewModel.retrievePokemon(id: id)

    }
    }

#Preview {
    DetailView(id: 78)
}
