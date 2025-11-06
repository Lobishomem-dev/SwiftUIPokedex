//
//  MainViewModel.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 03/11/25.
//

import Foundation
import SwiftUI


enum Destination: Hashable {
    case home
    case list
    case detail(id: Int)
}

class MainViewModel: ObservableObject {
    @Published var path = NavigationPath()
    @State var gifName: String?
 
    func goToList() {
        path.append(Destination.list)
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
    
}

