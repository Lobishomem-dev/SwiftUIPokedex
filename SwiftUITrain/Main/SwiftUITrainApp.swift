//
//  SwiftUITrainApp.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 03/11/25.
//

import SwiftUI

@main
struct SwiftUITrainApp: App {
    @StateObject var audioPlayerManager = AudioPlayerManager.shared

    var body: some Scene {
        WindowGroup {
            MainView()
                .environmentObject(audioPlayerManager)
        }
    }
}
