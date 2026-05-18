//
//  AppPredator.swift
//  Predators
//
//  Created by MOKSHA on 16/02/26.
//

import SwiftUI
import MapKit

struct MovieScene: Decodable, Identifiable {
    let id: Int
    let movie: String
    let sceneDescription: String
}

enum MovieName: String, Decodable, CaseIterable, Identifiable {
    case all
    case jurassicPark
    case jurassicPark3
    case theLostWorldJurassicPark
    case jurassicWorld
    case jurassicWorldFallenKingdom
    case jurassicWorldDominion
    
    var name: String {
        switch self {
        case .all:
            "All"
        case .jurassicPark:
            "Jurassic Park"
        case .jurassicPark3:
            "Jurassic Park III"
        case .theLostWorldJurassicPark:
            "The Lost World: Jurassic Park"
        case .jurassicWorld:
            "Jurassic World"
        case .jurassicWorldDominion:
            "Jurassic World: Dominion"
        case .jurassicWorldFallenKingdom:
            "Jurassic World: Fallen Kingdom"
        }
    }
    
    var id: MovieName {
        self
    }
}


enum PredatorsType: String, Decodable, CaseIterable, Identifiable {
    case all
    case land
    case air
    case sea
    
    var id: PredatorsType {
        self
    }

    var BackGroundColor: Color {
        switch self {
        case .air:
            .teal
        case .land:
            .brown
        case .sea:
            .blue
        case .all:
            .black
        }
    }
    
    var icon: String {
        switch self {
        case .all:
            "square.stack.3d.up.fill"
        case .air:
            "wind"
        case .land:
            "leaf.fill"
        case .sea:
            "drop"
        }
    }
}

struct AppexPredators: Decodable, Identifiable {
    let id: Int
    let name: String
    let type: PredatorsType
    let link: String
    let movies: [String]
    let latitude: Double
    let longitude: Double
    let movieScenes: [MovieScene]
    
    var predatorImage: String {
        name.lowercased().replacingOccurrences(of: " ", with: "")
    }
    
    var location: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
