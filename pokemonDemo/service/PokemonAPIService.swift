//
//  PokemonAPIService.swift
//  pokemonDemo
//
//  Created by song on 2026/6/25.
//

import Foundation

protocol PokemonFetch {
    func searchPokemon(name: String) async throws -> [PokemonSpecies]
}

class PokemonAPIService: PokemonFetch {
    func searchPokemon(name: String) async throws -> [PokemonSpecies] {
        return try await fetchPokemonSpecies(name: name)
    }
}
