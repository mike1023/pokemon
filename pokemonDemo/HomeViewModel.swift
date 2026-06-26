//
//  HomeViewModel.swift
//  pokemonDemo
//
//  Created by song on 2026/6/25.
//

import Foundation
import Combine
import Apollo


@MainActor
class HomeViewModel: ObservableObject {
    @Published var list: [PokemonAPI.PokemonSpeciesQuery.Data.Pokemon_v2_pokemonspecy] = []
    @Published var isLoading = false
    @Published var searchKeyword: String = ""
    @Published var showErrorAlert = false
    @Published var errorMessage = ""
    @Published var canLoadMore = true
    
    private var pokemonService: GraphQLServiceProtocol
    private var currentOffset: Int32 = 0
    
    
    convenience init() {
        self.init(pokemonService: ApolloGraphQLService.shared)
    }
        
    init(pokemonService: GraphQLServiceProtocol) {
        self.pokemonService = pokemonService
    }
    
    func searchPokemon(name: String) async {
        let trimKey = name.trimmingCharacters(in: .whitespaces)
        searchKeyword = trimKey
        guard !searchKeyword.isEmpty else { return }
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            currentOffset = 0
            canLoadMore = true
            list.removeAll()
            
            let result = try await pokemonService.searchPokemon(keyword: searchKeyword, limit: 30, offset: 0)
            list = result
            canLoadMore = result.count >= 30
        } catch let err as GraphQLNetworkError {
            errorMessage = err.localizedDescription
            showErrorAlert = true
        } catch {
            errorMessage = "Search Failed, please retry."
            showErrorAlert = true
        }
    }
    
    func loadMore() async {
        guard !isLoading, canLoadMore else { return }
        isLoading = true
        defer { isLoading = false }
        
        do {
            let result = try await pokemonService.searchPokemon(keyword: searchKeyword, limit: 30, offset: currentOffset + 30)
            list.append(contentsOf: result)
            currentOffset += 30
            canLoadMore = result.count >= 30
        } catch {
            errorMessage = "Search Failed, please retry."
            showErrorAlert = true
        }
    }
    
    private func fetchData() async {
        do {
            let query = PokemonAPI.PokemonSpeciesQuery(name: "%\(searchKeyword)%", limit: 30, offset: currentOffset)
            let responseData = try await pokemonService.query(query, cachePolicy: .fetchIgnoringCacheData)
            if responseData.pokemon_v2_pokemonspecies.count < 30 {
                canLoadMore = false
            }
            let items = responseData.pokemon_v2_pokemonspecies
            list.append(contentsOf: items)
            currentOffset += 30
        } catch {
            errorMessage = "Failed to fetch Pokémon species: \(error.localizedDescription)"
            showErrorAlert = true
            canLoadMore = false
        }
    }
    
    
}
