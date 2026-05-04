//
//  GenerationViewModel.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/29/26.
//

import SwiftUI
import Combine

class GenerationViewModel: ObservableObject {
    // Variables
    @Published var speciesList: [SpeciesSummaryModel] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""

    // API call function
    func fetchGeneration(id : Int) {
        guard let url = URL(string: "https://pokeapi.co/api/v2/generation/\(id)") else {
            print("Something went wrong")
            return
        }
        
        // Putting decoder in a variable and letting it convert from Snake Case
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        // Turn the loader on
        isLoading = true
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print ("Error retrieving data: \(error)")
                return
            }
            
            guard let data = data else {
                print("No data found")
                return
            }
            
            // Print for testing purposes
            print(String(data: data, encoding: .utf8))
            
            do {
                // API response
                let generation = try decoder.decode(GenerationResponse.self, from: data)
                // Sorting is needed as the call itself is mixed
                let sortedPokemon = generation.pokemonSpecies.sorted {
                    ($0.pokedexNumber ?? 0) < ($1.pokedexNumber ?? 0)
                }
                DispatchQueue.main.async {
                    self.speciesList = sortedPokemon
                    self.isLoading = false
                }
            } catch {
                print("Error during decoding: \(error)")
                DispatchQueue.main.async {
                    self.isLoading = false
                    self.errorMessage = error.localizedDescription
                }

            }
        }.resume()
    }
}
