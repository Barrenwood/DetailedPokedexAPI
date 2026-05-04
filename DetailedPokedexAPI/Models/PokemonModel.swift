//
//  PokemonModel.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/27/26.
//

import Foundation

// Total Pokemon
struct PokemonModel: Decodable, Identifiable {
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let abilities: [AbilityEntry]
    let types: [TypeEntry]
    let stats: [StatEntry]
    let sprites: Sprites
}

// Ability layers
struct AbilityEntry: Decodable {
    let ability: Ability
}

struct Ability: Decodable {
    let name: String
}

// Type layers
struct TypeEntry: Decodable {
    let slot: Int
    let type: PokemonType
}

struct PokemonType: Decodable {
    let name: String
}

// Stat layers
struct StatEntry: Decodable {
    let baseStat: Int
    let stat: Stat
}

struct Stat: Decodable {
    let name: String
}

// Sprite layer
struct Sprites: Decodable {
    let frontDefault: String
    let backDefault: String
}
