//
//  Network.swift
//  pokemonDemo
//
//  Created by song on 2026/5/13.
//

import Foundation
import Apollo



enum GraphQLNetworkError: LocalizedError {
    case emptyData
    case graphQLErrors([GraphQLError])
    
    var errorDescription: String? {
        switch self {
        case .emptyData:
            return "服务端未返回有效数据"
        case .graphQLErrors(let errors):
            return errors.map { $0.localizedDescription }.joined(separator: "\n")
        }
    }
}




//func fetchPokemonSpecies(name: String, limit: Int = 30, offset: Int = 0) async throws ->[PokemonSpecies] {
//    let url = URL(string: "https://beta.pokeapi.co/graphql/v1beta")!
//    var req = URLRequest(url: url)
//    req.httpMethod = "POST"
//    req.setValue("application/json", forHTTPHeaderField: "Content-Type")
//    let query = "query($name: String!, $limit: Int!, $offset: Int!) { pokemon_v2_pokemonspecies(where: { name: { _ilike: $name } } limit: $limit offset: $offset) { id name capture_rate pokemon_v2_pokemoncolor { name } pokemon_v2_pokemons{ id name pokemon_v2_pokemonabilities { pokemon_v2_ability{ name } } } } }"
//    let body: [String: Any] = [
//        "query": query,
//        "variables": [
//            "name": "%\(name)%",
//            "limit": limit,
//            "offset": offset
//        ]
//    ]
//    
//    req.httpBody = try JSONSerialization.data(withJSONObject: body)
//    let (data, _) = try await URLSession.shared.data(for: req)
//    let gqlResponse = try JSONDecoder().decode(GraphQLResponse<PokemonSpeciesResponseData>.self, from: data)
//    if let errors = gqlResponse.errors, !errors.isEmpty {
//        throw NetworkError.graphQLErrors(errors)
//    }
//    guard let responseData = gqlResponse.data else {
//        throw URLError(.badServerResponse)
//    }
//    return responseData.pokemon_v2_pokemonspecies
//}


