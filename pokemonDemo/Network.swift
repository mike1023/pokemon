//
//  Network.swift
//  pokemonDemo
//
//  Created by song on 2026/5/13.
//

import Foundation




struct GraphQLError: Decodable, LocalizedError {
    let message: String
    var errorDescription: String? {
        return message
    }
}

struct GraphQLResponse<T: Decodable>: Decodable {
    let data: T?
    let errors: [GraphQLError]?
}

enum NetworkError: Error {
    case graphQLErrors([GraphQLError])
}



func fetchPokemonSpecies(name: String, limit: Int = 30, offset: Int = 0) async throws ->[PokemonSpecies] {
    let url = URL(string: "https://beta.pokeapi.co/graphql/v1beta")!
    var req = URLRequest(url: url)
    req.httpMethod = "POST"
    req.setValue("application/json", forHTTPHeaderField: "Content-Type")
    let query = "query($name: String!, $limit: Int!, $offset: Int!) { pokemon_v2_pokemonspecies(where: { name: { _ilike: $name } } limit: $limit offset: $offset) { id name capture_rate pokemon_v2_pokemoncolor { name } pokemon_v2_pokemons{ id name pokemon_v2_pokemonabilities { pokemon_v2_ability{ name } } } } }"
    let body: [String: Any] = [
        "query": query,
        "variables": [
            "name": "%\(name)%",
            "limit": limit,
            "offset": offset
        ]
    ]
    
    req.httpBody = try JSONSerialization.data(withJSONObject: body)
    let (data, _) = try await URLSession.shared.data(for: req)
    let gqlResponse = try JSONDecoder().decode(GraphQLResponse<PokemonSpeciesResponseData>.self, from: data)
    if let errors = gqlResponse.errors, !errors.isEmpty {
        throw NetworkError.graphQLErrors(errors)
    }
    guard let responseData = gqlResponse.data else {
        throw URLError(.badServerResponse)
    }
    return responseData.pokemon_v2_pokemonspecies
}


