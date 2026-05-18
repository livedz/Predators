//
//  PredatorsData.swift
//  Predators
//
//  Created by MOKSHA on 16/02/26.
//

import SwiftUI
import Observation

@Observable
class PredatorsData {
    var allAppexPredators: [AppexPredators] = []
    var appexPredators: [AppexPredators] = []
    
    init() {
        decodeAppexPredatorsData()
    }
    func decodeAppexPredatorsData() {
        if let url = Bundle.main.url(forResource: "jpapexpredators", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                decoder.keyDecodingStrategy = .convertFromSnakeCase
                allAppexPredators = try decoder.decode([AppexPredators].self, from: data)
                appexPredators = allAppexPredators
            } catch {
                print("Error of Decording data: \(error)")
            }
        }
    }
    
    func  filtered(by type: PredatorsType, movie: MovieName, searchText: String, alphabetical: Bool) -> [AppexPredators] {
            var result = allAppexPredators
            
            // Filter by Type
            if type != .all {
                result = result.filter { $0.type == type }
            }
            
            // Filter by Movie
            if movie != .all {
                result = result.filter { $0.movies.contains(movie.name) }
            }
            
            // Search
            if !searchText.isEmpty {
                result = result.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
            }
            
            // Sort
            if alphabetical {
                result.sort { $0.name < $1.name }
            } else {
                result.sort { $0.id < $1.id }
            }
            
            return result
        }
}

