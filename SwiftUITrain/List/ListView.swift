//
//  ListView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 03/11/25.
//

import SwiftUI

struct ListView: View {
    @EnvironmentObject var audioPlayerManager: AudioPlayerManager
    @StateObject private var viewModel = ListViewModel()
    @State private var filterName: String = ""
    var backgroundColor: Color = Color(hue: 0.563, saturation: 0.525, brightness: 0.794)
    var body: some View {
        VStack {
            Spacer()
            TextField("Buscar por nombre", text: $filterName)
                .multilineTextAlignment(.center)
                .frame(width: 350, height: 50, alignment: .center)                .background(Color(hue: 0.643, saturation: 0.175, brightness: 0.996))
                .clipShape(RoundedRectangle(cornerRadius: 15))
            
            List(viewModel.filteredPokemonList(searchText: filterName)) { poke in
                ListCellView(poke: poke)
                    .listRowBackground(Capsule().fill(Color(hue: 0.643, saturation: 0.175, brightness: 0.996)))
            }
            .listRowSpacing(5)
            .listStyle(.sidebar)
            .task {
                await viewModel.retrieveData()
            }
            .scrollContentBackground(.hidden)
            .background(backgroundColor)
            
            .onAppear {
                changeSound()
            }
        }.background(backgroundColor)
    }
    
    func changeSound() {
        if audioPlayerManager.playlist != ["Body"] {
            audioPlayerManager.stop()
            audioPlayerManager.playlist = ["Body"]
            audioPlayerManager.playPause()
        }
    }
}


struct ListCellView: View {
    @StateObject private var viewModel = ListViewModel()
    var poke: PokemonEntry
    var body: some View {
        NavigationLink(value: Destination.detail(id: poke.id)) {
            HStack {
                
                Text(poke.specie?.name.capitalized ?? "Pokemon")
                    .font(.custom("PokemonGb", size: 14))
                    .foregroundColor(Color.black)
                
                Spacer()
                AsyncImage(url: viewModel.getImageURL(name: poke.specie?.name)) { view in
                    view.image?.resizable()
                    view.image?.scaledToFill()
                }.padding(.bottom, 40.0).frame(width: 40, height: 40)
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
        .environmentObject(AudioPlayerManager.shared)
}
