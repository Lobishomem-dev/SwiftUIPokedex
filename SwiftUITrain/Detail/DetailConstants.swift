//
//  DetailConstants.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 10/11/25.
//

import Foundation

enum idForTypeName: Int {
    case normal = 1
    case fighting = 2
    case flying = 3
    case poison = 4
    case ground = 5
    case rock = 6
    case bug = 7
    case ghost = 8
    case steel = 9
    case fire = 10
    case water = 11
    case grass = 12
    case electric = 13
    case psychic = 14
    case ice = 15
    case dragon = 16
    case dark = 17
    case fairy = 18
    case stellar = 19
}

extension idForTypeName: CaseIterable {}
    func getTypeID(for stringValue: String) -> Int? {
        return idForTypeName.allCases.first { "\($0)" == stringValue }?.rawValue
    }
