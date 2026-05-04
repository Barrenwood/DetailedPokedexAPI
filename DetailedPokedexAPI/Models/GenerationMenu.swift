//
//  GenerationMenu.swift
//  DetailedPokedexAPI
//
//  Created by DUGGINS, LUKE B. on 4/29/26.
//

import SwiftUI

struct GenerationMenu: Identifiable {
    let id: Int
    let label: String
    let region: String
    let range: String
}

// Array for easy menu iteration
let generations: [GenerationMenu] = [
    GenerationMenu(id: 1, label: "Generation I", region: "Kanto", range: "1-151"),
    GenerationMenu(id: 2, label: "Generation II", region: "Johto", range: "152-251"),
    GenerationMenu(id: 3, label: "Generation III", region: "Hoenn", range: "252-386"),
    GenerationMenu(id: 4, label: "Generation IV", region: "Sinnoh", range: "387-493"),
    GenerationMenu(id: 5, label: "Generation V", region: "Unova", range: "494-649"),
    GenerationMenu(id: 6, label: "Generation VI", region: "Kalos", range: "650-721"),
    GenerationMenu(id: 7, label: "Generation VII", region: "Alola", range: "722-809"),
    GenerationMenu(id: 8, label: "Generation VIII", region: "Galar", range: "810-905"),
    GenerationMenu(id: 9, label: "Generation IX", region: "Paldea", range: "906-1025"),
]
