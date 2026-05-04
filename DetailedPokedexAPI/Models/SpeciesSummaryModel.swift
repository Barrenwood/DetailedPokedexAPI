//
//  SpeciesSummaryModel.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/29/26.
//

import SwiftUI

// Seperate struct to make the array easier to step through
struct GenerationResponse: Codable {
    let pokemonSpecies: [SpeciesSummaryModel]
}

struct SpeciesSummaryModel: Codable, Identifiable {
    let name: String
    let url: String
    var id: String {name}
    
    // Variable to make the pokedex number more managable
    var pokedexNumber: Int? {
        url.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
            .split(separator: "/")
            .last
            .flatMap { Int($0) }
    }
}
