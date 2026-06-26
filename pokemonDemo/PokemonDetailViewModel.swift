//
//  PokemonDetailViewModel.swift
//  pokemonDemo
//
//  Created by song on 2026/6/25.
//

import SwiftUI
import Combine

@MainActor
class PokemonDetailViewModel: ObservableObject {
    @Published var pokemon: PokemonAPI.PokemonSpeciesQuery.Data.Pokemon_v2_pokemonspecy.Pokemon_v2_pokemon
    
    init(pokemon: PokemonAPI.PokemonSpeciesQuery.Data.Pokemon_v2_pokemonspecy.Pokemon_v2_pokemon) {
        self.pokemon = pokemon
    }
    
    func goBackToHome(router: AppRouter) {
        router.path = NavigationPath()
    }
}
