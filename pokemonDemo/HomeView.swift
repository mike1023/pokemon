//
//  ContentView.swift
//  pokemonDemo
//
//  Created by song on 2026/5/12.
//

import SwiftUI

struct HomeView: View {
    @State var input: String = ""
    @StateObject private var viewModel = HomeViewModel()
//    @State private var list: [PokemonSpecies] = []
//    @State private var isLoading = false
    @StateObject private var router = AppRouter()
//    @State private var searchKeyword: String = ""
    
//    @State private var showErrorAlert = false
//    @State private var errorMessage = ""
    @FocusState private var isFocused: Bool
    
    var body: some View {
        NavigationStack(path: $router.path, root: {
            VStack(spacing: 20) {
                TextField("Search Pokemon Species", text: $input)
                    .focused($isFocused)
                    .padding()
                    .background(.gray.opacity(0.1))
                    .cornerRadius(12)
                
                Button {
                    isFocused = false
                    Task {
                        await viewModel.searchPokemon(name: input)
                        if !viewModel.showErrorAlert {
                            router.path.append(Route.searchResult)
                        }
                    }
                } label: {
                    HStack(spacing: 8) {
                        if viewModel.isLoading {
                            ProgressView()
                                .tint(.white)
                        }
                        Text("Search")
                    }
                    .padding()
                    .background(input.isEmpty ? .gray : .blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .disabled(input.isEmpty || viewModel.isLoading)
                Spacer()
            }
            .alert("Search Failed", isPresented: $viewModel.showErrorAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(viewModel.errorMessage)
            }
            .navigationTitle("Home")
            .padding()
            .navigationDestination(for: String.self) { value in
                if value == Route.searchResult {
                    SearchResultView(list: viewModel.list, name: viewModel.searchKeyword)
                }
            }
            .navigationDestination(for: Pokemon.self) { pokemon in
                PokemonDetailView(pokemon: pokemon)
            }
        })
        .environmentObject(router)
    }
}

#Preview {
    HomeView()
}
