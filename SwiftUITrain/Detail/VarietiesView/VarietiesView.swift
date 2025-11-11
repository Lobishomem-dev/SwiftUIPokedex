//
//  VarietiesView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 10/11/25.
//

import SwiftUI

struct VarietiesView: View {
    @StateObject var viewModel = DetailViewModel.shared
    var backgroundColor: Color
    var varieties: [PokemonVarieties]
    var body: some View {
        List {
                ForEach(varieties, id: \.form?.name) { item in
                    if !(item.isDefault ?? true) {
                        VStack {
                            Text(item.form?.name?.capitalized ?? "")
                                .font(CustomFont.titleSolid.font(size: 25))
                                .foregroundStyle(Color(hue: 0.763, saturation: 0.693, brightness: 0.526))
                                .shadow(radius: 5)
                                .multilineTextAlignment(.center)
                            Spacer()
                            AsyncImage(url: viewModel.imagePath(id: getIdFromUrl(item.form?.url))) { image in
                                        image
                                            .resizable()
                                            .scaledToFit()
                                    } placeholder: {
                                        ProgressView()
                                    }
                                    .containerRelativeFrame(.horizontal) { length, axis in
                                        length * 0.9}
                        }
                        .containerRelativeFrame(.horizontal) { length, axis in
                            length }
                    }
                }
                .containerRelativeFrame(.horizontal) { length, axis in
                    length }
                .listRowBackground(Color(hue: 0.602, saturation: 0.245, brightness: 0.859))
            
        }
        .scrollContentBackground(.hidden)
        .background(backgroundColor)
        
    }
    
    func getIdFromUrl(_ url: String?) -> Int {
        guard let url = url else { return 0 }
        let id = url.split(separator: "n/").last?.replacingOccurrences(of: "/", with: "") ?? ""
        let idInt = Int(id) ?? 0
        return idInt
    }
}

#Preview {
    VarietiesView(backgroundColor: Color(hue: 0.602, saturation: 0.245, brightness: 0.859), varieties:[PokemonVarieties(isDefault: false, form: Form(name: "rapidash-Galar", url: "https://pokeapi.co/api/v2/pokemon/10163/")),])
}
