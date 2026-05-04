//
//  DashboardView.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/27/26.
//

import SwiftUI

struct DashboardView: View {
    @StateObject private var pokemonViewModel = PokemonViewModel()
    @StateObject private var generationViewModel = GenerationViewModel()
    @State private var pokemonInfo: PokemonModel? = nil
    @State var selectedPokemon: String? = nil
    
    @State private var selectedGeneration: Int = 1
    var body: some View {
        TabView {
            NavigationStack {
                // Background Image
                ZStack{
                    Image(.pokedexBackground)
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .ignoresSafeArea()
                    VStack{
                        // Header
                        Text("Please select the generation of the pokemon you would like to view!")
                            .background(Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        
                        // Generation Dropdown Menu
                        Picker("Generation", selection: $selectedGeneration) {
                            ForEach(generations) {
                                gen in Text("\(gen.label) - \(gen.region)").tag(gen.id)
                            }
                        }.background(Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .pickerStyle(.menu)
                        
                        // Pokemon Fetch Button
                        Button("Get a list of pokemon from Generation \(selectedGeneration)") {
                            generationViewModel.fetchGeneration(id: selectedGeneration)
                        }.background(Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        
                        // Display a list of icons for the generations Pokemon
                        if generationViewModel.isLoading {
                            ProgressView()
                        } else {
                            List {
                                ForEach(generationViewModel.speciesList) { species in
                                    HStack {
                                        Text((species.pokedexNumber.map { "#\(String(format: "%03d", $0))" } ?? "???")) // Here to make the Pokedex Number more visually appealing
                                            .foregroundStyle(.secondary)
                                            .font(.caption)
                                            .frame(width: 40, alignment: .leading)
                                        Text(species.name.capitalized)
                                    }.onTapGesture {
                                        selectedPokemon = species.id
                                        if let selectedPokemon {
                                            pokemonViewModel.fetchPokemon(id: selectedPokemon)
                                        }
                                    }
                                    
                                }                }.scrollContentBackground(.hidden)
                        }
                    }.padding(60)
                }.fullScreenCover(item: $pokemonViewModel.pokemon, content: { poke in PokemonCard(pokemon: poke)
                })
            }.tabItem {
                Label("Pokedex", systemImage: "network")
            }
            DeveloperView().tabItem {
                Label("Developers", systemImage: "person.3")
            }
            APIView().tabItem {
                Label("API", systemImage: "cloud.fill")
            }
        }
    }
}

#Preview {
    DashboardView()
}
