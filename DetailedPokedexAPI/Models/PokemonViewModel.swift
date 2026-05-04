//
//  PokemonViewModel.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/27/26.
//

import SwiftUI
import Combine

class PokemonViewModel: ObservableObject {
    // Variables
    @Published var pokemon: PokemonModel?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""

    // API call function
    func fetchPokemon(id : String) {
        guard let url = URL(string: "https://pokeapi.co/api/v2/pokemon/\(id)") else {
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
                let pokemon = try decoder.decode(PokemonModel.self, from: data)
                DispatchQueue.main.async {
                    self.pokemon = pokemon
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
