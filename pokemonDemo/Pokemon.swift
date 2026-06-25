//
//  Pokemon.swift
//  pokemonDemo
//
//  Created by song on 2026/5/14.
//

import Foundation


//struct PokemonSpeciesResponse: Codable {
//    let data: PokemonSpeciesData
//}
struct PokemonSpeciesResponseData: Decodable {
    let pokemon_v2_pokemonspecies: [PokemonSpecies]
}

struct PokemonSpeciesData: Codable {
    let pokemon_v2_pokemonspecies: [PokemonSpecies]
}

struct PokemonSpecies: Codable, Identifiable, Hashable{
    let id: Int
    let name: String
    let capture_rate: Int?
    let pokemon_v2_pokemoncolor: PokemonColor?
    let pokemon_v2_pokemons: [Pokemon]
}
struct Pokemon: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let pokemon_v2_pokemonabilities: [PokemonAbilityEntry]
}
struct PokemonAbilityEntry: Codable, Hashable {
    let pokemon_v2_ability: PokemonAbility
}
struct PokemonAbility: Codable, Hashable {
    let name: String
}

struct PokemonColor: Codable, Hashable {
    let name: String
}
