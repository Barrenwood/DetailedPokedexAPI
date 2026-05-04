//
//  PokemonCard.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/29/26.
//

import SwiftUI

struct PokemonCard: View {
    let pokemon: PokemonModel
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ZStack{
            Image(.pokemonInfoBackground)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea()
            VStack{
                // Display the name
                Text(pokemon.name.capitalized)
                    .background(Color(.systemGray6))
                    .font(Font.largeTitle.bold())
                    .cornerRadius(8)
                
                // Display the typing
                Text("Typing").background(Color(.systemGray6)).cornerRadius(8)
                HStack {
                    ForEach(pokemon.types, id: \.type.name) { type in
                        Text(type.type.name.capitalized)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                    }
                }
                
                // Display the physical attributes
                HStack {
                    Text("Height: \(pokemon.height / 10) m").background(Color(.systemGray6)).cornerRadius(8)
                    Text("Weight: \(pokemon.weight / 10) kg").background(Color(.systemGray6)).cornerRadius(8)
                }
                
                // Display the abilities
                Text("Abilities").background(Color(.systemGray6)).cornerRadius(8)
                HStack {
                    ForEach(pokemon.abilities, id: \.ability.name) { ability in
                        Text(ability.ability.name.capitalized)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                    }
                }
                
                // Display all the base stats
                Text("HP: \(pokemon.stats[0].baseStat)").background(Color(.systemGray6)).cornerRadius(8)
                Text("Attack: \(pokemon.stats[1].baseStat)").background(Color(.systemGray6)).cornerRadius(8)
                Text("Defense: \(pokemon.stats[2].baseStat)").background(Color(.systemGray6)).cornerRadius(8)
                Text("Special Attack: \(pokemon.stats[3].baseStat)").background(Color(.systemGray6)).cornerRadius(8)
                Text("Special Defense: \(pokemon.stats[4].baseStat)").background(Color(.systemGray6)).cornerRadius(8)
                Text("Speed: \(pokemon.stats[5].baseStat)").background(Color(.systemGray6)).cornerRadius(8)
                
                // Display the sprites
                HStack {
                    if let url = URL (string: pokemon.sprites.frontDefault) {
                        AsyncImage(url: url) { image in
                            image
                                .image
                                .scaledToFit()
                                .background(Color(.systemGray6))
                                .cornerRadius(8)
                        }
                    }
                    if let url = URL (string: pokemon.sprites.backDefault) {
                        AsyncImage(url: url) { image in
                            image
                                .image
                                .scaledToFit()
                                .background(Color(.systemGray6))
                                .cornerRadius(8)
                        }
                    }
                }
                
                Button(action: {dismiss()}){
                    Text("Return to Dex")
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(20)
                }
            }
        }
    }
}
