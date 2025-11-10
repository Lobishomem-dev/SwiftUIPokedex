//
//  VarietiesView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 10/11/25.
//

import SwiftUI

struct VarietiesView: View {
    @StateObject var viewModel = DetailViewModel()
    var varieties: [PokemonVarieties]
    var body: some View {
        List {
            VStack {
                ForEach(varieties, id: \.form?.name) { item in
                    if !(item.isDefault ?? true) {
                        Text(item.form?.name ?? "")
                            .multilineTextAlignment(.center)
                        AsyncImage(url: viewModel.imagePath(id: getIdFromUrl(item.form?.url), isShiny: false))
                    }
                }
            }

        }
    }
    
    func getIdFromUrl(_ url: String?) -> Int {
        guard let url = url else { return 0 }
        let id = url.split(separator: "n/").last?.replacingOccurrences(of: "/", with: "") ?? ""
        let idInt = Int(id) ?? 0
        return idInt
    }
}

#Preview {
    VarietiesView(varieties:[PokemonVarieties(isDefault: false, form: Form(name: "rapidash-Galar", url: "https://pokeapi.co/api/v2/pokemon/10163/")),])
}
