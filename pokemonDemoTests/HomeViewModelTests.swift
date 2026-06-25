//
//  HomeViewModelTests.swift
//  pokemonDemoTests
//
//  Created by song on 2026/6/25.
//

import XCTest
@testable import pokemonDemo

class MockPokemonAPIService: PokemonFetch {
    
    enum MockResult {
        case success([PokemonSpecies])
        case failure(Error)
    }
    
    var result: MockResult = .success([])
    
    var searchPokemonCalled = false
    var lastSearchedName: String?
    
    func searchPokemon(name: String) async throws -> [PokemonSpecies] {
        searchPokemonCalled = true
        lastSearchedName = name
        
        switch result {
        case .success(let species):
            return species
        case .failure(let error):
            throw error
        }
    }
    
}

@MainActor
final class HomeViewModelTests: XCTestCase {
    
    var viewModel: HomeViewModel!
    var mockService: MockPokemonAPIService!

    override func setUp() {
        super.setUp()
        mockService = MockPokemonAPIService()
        viewModel = HomeViewModel(pokemonService: mockService)
    }

    override func tearDown() {
        viewModel = nil
        mockService = nil
        super.tearDown()
    }
    
    func testSearch_Success() async {
        let expectedSpecies = [PokemonSpecies(id: 1, name: "test1", capture_rate: 80, pokemon_v2_pokemoncolor: PokemonColor(name: "red"), pokemon_v2_pokemons: [])]
        mockService.result = .success(expectedSpecies)
        await viewModel.searchPokemon(name: "Test")
        
        XCTAssertTrue(mockService.searchPokemonCalled, "searchPokemon should be called")
        XCTAssertEqual(mockService.lastSearchedName, "test", "keyword should be lowercased and trimmed")
        XCTAssertFalse(viewModel.isLoading, "loading should be false")
        XCTAssertEqual(viewModel.list.count, 1, "list should contain one species")
        XCTAssertEqual(viewModel.list.first?.name, "test1", "species name should match test1")
        XCTAssertFalse(viewModel.showErrorAlert, "error alert should not be shown")
    }
    
    func testSearch_Failure() async {
        let graphQLError = GraphQLError(message: "invalid query")
        mockService.result = .failure(NetworkError.graphQLErrors([graphQLError]))
        
        await viewModel.searchPokemon(name: "Invalid")
        
        XCTAssertTrue(mockService.searchPokemonCalled, "searchPokemon should be called")
        XCTAssertFalse(viewModel.isLoading, "loading should be false")
        XCTAssertTrue(viewModel.list.isEmpty, "list should be empty")
        XCTAssertTrue(viewModel.showErrorAlert, "should show error alert")
        XCTAssertEqual(viewModel.errorMessage, "invalid query", "error from GraphQL errors")
    }
    
    func testSearch_GenericFailure() async {
        let error = NSError(domain: "testError", code: -1, userInfo: nil)
        mockService.result = .failure(error)
        
        await viewModel.searchPokemon(name: "Failure")
        
        XCTAssertTrue(mockService.searchPokemonCalled, "searchPokemon should be called")
        XCTAssertFalse(viewModel.isLoading, "loading should be false")
        XCTAssertTrue(viewModel.list.isEmpty, "list should be empty")
        XCTAssertTrue(viewModel.showErrorAlert, "should show error alert")
        XCTAssertEqual(viewModel.errorMessage, "Search Failed, please retry.", "show error")
    }
    
    func testSearch_EmptyInput() async {
        await viewModel.searchPokemon(name: " ")
        XCTAssertFalse(mockService.searchPokemonCalled, "searchPokemon shouldn't be called")
        XCTAssertFalse(viewModel.isLoading, "loading shouldn't changed")
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }

}
