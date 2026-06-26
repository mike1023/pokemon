//
//  PokemonAPIService.swift
//  pokemonDemo
//
//  Created by song on 2026/6/25.
//

import Foundation
import Apollo

protocol GraphQLServiceProtocol {
    func searchPokemon(keyword: String, limit: Int32, offset: Int32) async throws -> [PokemonAPI.PokemonSpeciesQuery.Data.Pokemon_v2_pokemonspecy]
    func query<T: GraphQLQuery>(_ operation: T, cachePolicy: CachePolicy_v1?) async throws -> T.Data
}

class ApolloGraphQLService: GraphQLServiceProtocol {

    static let shared = ApolloGraphQLService()
    private let client: ApolloClient
    
    init() {
        let endpoint = URL(string: "https://beta.pokeapi.co/graphql/v1beta")!
        self.client = ApolloClient(url: endpoint)
    }
    
    func query<T>(_ operation: T, cachePolicy: CachePolicy_v1? = .fetchIgnoringCacheData) async throws -> T.Data where T : GraphQLQuery {
        return try await withCheckedThrowingContinuation { continuation in
            client.fetch(query: operation, cachePolicy: cachePolicy) { result in
                switch result {
                case .success(let graphResult):
                    // 优先抛出GraphQL业务错误
                    if let errs = graphResult.errors, !errs.isEmpty {
                        continuation.resume(throwing: GraphQLNetworkError.graphQLErrors(errs))
                        return
                    }
                    guard let data = graphResult.data else {
                        continuation.resume(throwing: GraphQLNetworkError.emptyData)
                        return
                    }
                    continuation.resume(returning: data)
                case .failure(let networkErr):
                    continuation.resume(throwing: networkErr)
                }
            }
        }
    }
    
    func searchPokemon(keyword: String, limit: Int32 = 30, offset: Int32 = 0) async throws -> [PokemonAPI.PokemonSpeciesQuery.Data.Pokemon_v2_pokemonspecy] {
        let trimKey = keyword.trimmingCharacters(in: .whitespaces)
        let query = PokemonAPI.PokemonSpeciesQuery(
            name: "%\(trimKey)%",
            limit: limit,
            offset: offset
        )
        let res = try await self.query(query, cachePolicy: .fetchIgnoringCacheData)
        return res.pokemon_v2_pokemonspecies
    }
}
