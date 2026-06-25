//
//  HomeViewModel.swift
//  pokemonDemo
//
//  Created by song on 2026/6/25.
//

import Foundation
import Combine

@MainActor
class HomeViewModel: ObservableObject {
    @Published var list: [PokemonSpecies] = []
    @Published var isLoading = false
    @Published var searchKeyword: String = ""
    @Published var showErrorAlert = false
    @Published var errorMessage = ""
    
    private var pokemonService: PokemonFetch
    
    convenience init() {
        self.init(pokemonService: PokemonAPIService())
    }
        
    init(pokemonService: PokemonFetch) {
        self.pokemonService = pokemonService
    }

    func searchPokemon(name: String) async {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !trimmedName.isEmpty else {
            return
        }
        
        isLoading = true
        searchKeyword = trimmedName
        
        do {
            list = try await pokemonService.searchPokemon(name: trimmedName)
        } catch let NetworkError.graphQLErrors(errors) {
            let msg = errors.map { $0.message }.joined(separator: "\n")
            print("GraphQL errors: \(msg)")
            errorMessage = errors.first?.message ?? "An unknown GraphQL error occurred."
            showErrorAlert = true
        } catch {
            print("error: \(error)")
            errorMessage = "Search Failed, please retry."
            showErrorAlert = true
        }
        
        isLoading = false
    }
}
