//
//  ContentView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 03/11/25.
//

import SwiftUI

struct MainView: View {
    @StateObject private var appConfig = AppConfig()
    @StateObject private var viewModel = MainViewModel()
    var logoURL = URL(string: AppConfig().config?.logoURL ?? "")
    var body: some View {
        NavigationStack(path: $viewModel.path) {
            VStack(alignment: .center) {
                AsyncImage(url: logoURL) { image in
                    image.image?.resizable()
                }.frame(width: 250, height: 200, alignment: .top)
                
                Spacer()
                NavigationLink(value: Destination.list) {
                    Text("Entrar")
                }
                .navigationDestination(for: Destination.self) { destination in
                    switch destination {
                    case .list:
                        ListView()
                    case .detail(let id):
                        DetailView(id: id)
                    default:
                        MainView()
                    }
                }
            }.padding(.horizontal, 100.0).background(Color.white).frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

#Preview {
    MainView()
}
