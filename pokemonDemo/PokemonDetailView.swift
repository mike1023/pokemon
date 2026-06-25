//
//  PokemonDetailView.swift
//  pokemonDemo
//
//  Created by song on 2026/5/13.
//

import SwiftUI

struct PokemonDetailView: View {
    @EnvironmentObject var router: AppRouter
    
    @StateObject private var viewModel: PokemonDetailViewModel
    
    init(pokemon: Pokemon) {
        _viewModel = StateObject(wrappedValue: PokemonDetailViewModel(pokemon: pokemon))
    }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Name: \(viewModel.pokemon.name)")
                    .font(.title)
                Text("Abilities:")
                    .font(.headline)
                ForEach(viewModel.pokemon.pokemon_v2_pokemonabilities, id: \.pokemon_v2_ability.name) { ability in
                    Text("\(ability.pokemon_v2_ability.name)")
                        .foregroundStyle(.orange)
                }
                
                Button {
                    viewModel.goBackToHome(router: router)
                } label: {
                    HStack(spacing: 8) {
                        Text("Back to home")
                    }
                    .padding()
                    .background(.blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }

            }
            .padding()
        }
        .navigationTitle("Detail")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}

#Preview {
    let pokemon = Pokemon(id: 1, name: "ss", pokemon_v2_pokemonabilities: [PokemonAbilityEntry(pokemon_v2_ability: PokemonAbility(name: "ss"))])
    PokemonDetailView(pokemon: pokemon)
}
