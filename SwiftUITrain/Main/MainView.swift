//
//  ContentView.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 03/11/25.
//

import SwiftUI
import Foundation

struct MainView: View {
    @StateObject var soundManager = AudioPlayerManager.shared
    @StateObject private var appConfig = AppConfig()
    @StateObject private var viewModel = MainViewModel.shared
    var logoURL = URL(string: AppConfig().config?.logoURL ?? "")
    
    var body: some View {
        NavigationStack(path: $viewModel.path) {
            VStack(alignment: .center) {
                
                titleView(logoURL: logoURL)
                
                Spacer()
                
                GifView().frame(width: 100, height: 130)
                
                continueButtonView()
                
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
            }.padding(.horizontal, 100.0).background(Color(red: 0.973, green: 0.973, blue: 0.973)).frame(maxWidth: .infinity, maxHeight: .infinity)
                .onAppear {
                    soundManager.setupAudioSession()
                    soundManager.stop()
                    soundManager.playlist = ["Intro","Title"]
                    soundManager.playPause()
                }
                .environmentObject(soundManager)
            
        }
        
        
    }
    
    struct titleView: View {
        var logoURL: URL?
        var body: some View {
            AsyncImage(url: logoURL) { image in
                image.image?.resizable()
            }.frame(width: 250, height: 200, alignment: .top)
            StrokeText(text: "POKEDEX NACIONAL", width: 3, color: .blue)
                .font(CustomFont.titleSolid.font(size: 25))
                .shadow(color: Color(red: 0.115, green: 0.282, blue: 0.505),radius: 3)
                .foregroundColor(Color(red: 0.97, green: 0.788, blue: 0.017))
                .frame(width: 400)
        }
    }
    
    struct continueButtonView: View {
        var body: some View {
            NavigationLink(value: Destination.list) {
                VStack {
                    Image("ball_ico")
                        .resizable()
                        .frame(width: 50, height: 50)
                    StrokeText(text: "Entrar", width: 1, color: .blue)
                        .font(CustomFont.titleSolid.font(size: 15))
                        .shadow(color: Color(red: 0.115, green: 0.282, blue: 0.505),radius: 1)
                        .foregroundColor(Color(red: 0.97, green: 0.788, blue: 0.017))
                }
                .simultaneousGesture(TapGesture().onEnded {
                    AudioPlayerManager.shared.soundEffect(name: "selection")
                })
            }
        }
    }
}

#Preview {
    MainView()
}
