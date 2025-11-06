//
//  ListView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 03/11/25.
//

import SwiftUI

struct ListView: View {
    @StateObject private var viewModel = ListViewModel()
    var backgroundColor: Color = Color(hue: 0.563, saturation: 0.525, brightness: 0.794)
    var body: some View {
        VStack {
            Spacer()
                .frame(height: 60.0)
            List(viewModel.pokemonList) { poke in
                ListCellView(poke: poke)
                    .listRowBackground(
                                Capsule()
                                    .fill(Color(hue: 0.646, saturation: 0.175, brightness: 0.996))
                            )
            }
            .listRowSpacing(5)
            .listStyle(.sidebar)
            .task {
                await viewModel.retrieveData()
            }
            .scrollContentBackground(.hidden)
            .background(backgroundColor)
            
            
        }.background(backgroundColor)
    }
}


struct ListCellView: View {
    @StateObject private var viewModel = ListViewModel()
    var poke: PokemonEntry
    var body: some View {
        NavigationLink(value: Destination.detail(id: poke.id ?? 1)) {
            HStack() {
                Text(poke.specie?.name?.capitalized ?? "Pokemon")
                    .font(.custom("PokemonGb", size: 14))
                    .foregroundColor(Color.black)
                Spacer()
                Text(completeNumber(poke.id))
            }
            
        }
    }
    
    func completeNumber(_ number: Int?) -> String {
        var stringNumber = ""
        guard let int = number else { return stringNumber }
        let str = String(int)
        stringNumber = str
        if str.count == 1 {
            stringNumber = "00\(str)"
            return stringNumber

        } else if str.count == 2 {
            stringNumber = "0\(str)"
            return stringNumber

        }
        return stringNumber
    }
    
}


#Preview {
    ListView()
}
