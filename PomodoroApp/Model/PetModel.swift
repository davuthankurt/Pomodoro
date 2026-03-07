//
//  PetModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 18.01.2026.
//

import UIKit

enum PetModel: String, Codable, CaseIterable, Identifiable {
    case rabbit
    case cat
    case dog
    case hamster
    case bird
    
    var id: Self { self }
    
    var displayName: String {
        switch self {
        case .rabbit:
            "Rabbit"
        case .cat:
            "Cat"
        case .dog:
            "Dog"
        case .hamster:
            "Hamster"
        case .bird:
            "Bird"
        }
    }
    
    private var baseAssetName: String {
        rawValue.capitalized
    }
    
    var happy: String {
        "\(baseAssetName)_happy"
    }
    var sad: String {
        "\(baseAssetName)_sad"
    }
    var normal: String {
        "\(baseAssetName)_normal"
    }
    var sleeping: String {
        "\(baseAssetName)_sleeping"
    }
}


enum Day: String, CaseIterable {
    case monday, tuesday, wednesday, thursday, friday, saturday, sunday
        
    var displayName: String {
        switch self {
        case .monday:    return "Mon"
        case .tuesday:   return "Tue"
        case .wednesday: return "Wed"
        case .thursday:  return "Thu"
        case .friday:    return "Fri"
        case .saturday:  return "Sat"
        case .sunday:    return "Sun"
        }
    }
    
}
