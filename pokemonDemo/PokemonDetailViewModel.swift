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
    @Published var pokemon: Pokemon
    
    init(pokemon: Pokemon) {
        self.pokemon = pokemon
    }
    
    func goBackToHome(router: AppRouter) {
        router.path = NavigationPath()
    }
}
