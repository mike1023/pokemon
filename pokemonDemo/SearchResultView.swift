//
//  SearchResultView.swift
//  pokemonDemo
//
//  Created by song on 2026/5/12.
//

import SwiftUI

struct SearchResultView: View {
    @EnvironmentObject var router: AppRouter
    let list: [PokemonSpecies]
    let name: String
    
    @State private var offset = 0
    @State private var allItems: [PokemonSpecies] = []
    private let limit = 30
    @State private var isLoading = false
    
    var body: some View {
        Group {
            if allItems.isEmpty {
                VStack(spacing: 20) {
                    Text("No Results Found")
                        .font(.title)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    ForEach(Array(allItems.enumerated()), id: \.element.id) { speciesIdx, species in
                        Section {
                            ForEach(Array(species.pokemon_v2_pokemons.enumerated()), id: \.element.id) { pokeIndex, p in
                                PokemonRowView(pokemon: p, species: species)
                                    .onAppear {
                                        if shouldLoadMore(speciesIndex: speciesIdx, pokeIndex: pokeIndex) {
                                            loadMore()
                                        }
                                    }
                            }
                        } header: {
                            SpeciesHeaderView(species: species)
                        }
                        .listRowInsets(.init())
                        .listRowSeparator(.hidden)
                    }
                }
            }
        }
        .navigationTitle("Result")
        .onAppear {
            guard allItems.isEmpty else { return }
            allItems = list
            offset = list.count
        }
    }
    
    private func shouldLoadMore(speciesIndex: Int, pokeIndex: Int) -> Bool {
        let isLastSpecies = speciesIndex == allItems.count - 1
        
        let pokemonCount = allItems[speciesIndex].pokemon_v2_pokemons.count
        let isNearLastPokemon = pokeIndex >= pokemonCount - 3
        
        return isLastSpecies && isNearLastPokemon
    }
    
    
    private func loadMore() {
        guard !isLoading else { return }
        isLoading = true
        Task {
            do {
                let newItems = try await fetchPokemonSpecies(
                    name: name,
                    offset: offset
                )
                await MainActor.run {
                    allItems.append(contentsOf: newItems)
                    offset += limit
                    isLoading = false
                }
            } catch {
                await MainActor.run {
                    isLoading = false
                }
            }
        }
    }
}

struct SpeciesHeaderView: View {
    let species: PokemonSpecies
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Name: \(species.name)")
                .font(.headline)
            Text("Capture Rate: \(species.capture_rate ?? 0)")
                .font(.subheadline)
                .foregroundColor(.secondary)
            Text("Pokémons: ")
                .font(.caption)
                .bold()
                .padding(.top, 2)
        }
        .padding(.vertical, 8)
        
    }
}

struct PokemonRowView: View {
    let pokemon: Pokemon
    let species: PokemonSpecies
    @EnvironmentObject var router: AppRouter
    
    var body: some View {
        Text(pokemon.name)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(backgroundColor)
            .onTapGesture {
                router.path.append(pokemon)
            }
    }
    
    private var backgroundColor: Color {
        let colorName = species.pokemon_v2_pokemoncolor?.name.lowercased()
        switch colorName {
        case "red": return .red.opacity(0.1)
        case "blue": return .blue.opacity(0.1)
        case "green": return .green.opacity(0.1)
        case "yellow": return .yellow.opacity(0.1)
        case "black": return .black.opacity(0.1)
        case "purple": return .purple.opacity(0.1)
        case "brown": return .brown.opacity(0.1)
        case "gray": return .gray.opacity(0.1)
        case "white": return .white
        default: return .gray.opacity(0.1)
        }
    }
}

#Preview {
    SearchResultView(list: [], name: "")
}
