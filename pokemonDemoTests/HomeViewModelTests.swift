//
//  HomeViewModelTests.swift
//  pokemonDemoTests
//
//  Created by song on 2026/6/25.
//

import XCTest
import Apollo
import ApolloTestSupport
@testable import pokemonDemo




typealias Pokemon_Species = PokemonAPI.PokemonSpeciesQuery.Data.Pokemon_v2_pokemonspecy
class MockPokemonAPIService: GraphQLServiceProtocol {
    
    enum MockResult {
        case success([Pokemon_Species])
        case failure(Error)
    }
    
    var result: MockResult = .success([])
    
    var searchPokemonCalled = false
    var lastSearchedName: String?
    
    func query<T>(_ operation: T, cachePolicy: CachePolicy_v1?) async throws -> T.Data where T : GraphQLQuery {
        throw NSError(domain: "mock", code: -1)
    }
    
    func searchPokemon(keyword: String, limit: Int32, offset: Int32) async throws -> [Pokemon_Species] {
        searchPokemonCalled = true
        lastSearchedName = keyword
        switch result {
        case .success(let arr):
            return arr
        case .failure(let err):
            throw err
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
    
    private static func makeMockSpecy(
        id: Int,
        name: String,
        captureRate: Int?,
        colorName: String? = nil
    ) async -> PokemonAPI.PokemonSpeciesQuery.Data.Pokemon_v2_pokemonspecy {
        // 1. 构造颜色子对象
        let colorMock: Mock<Pokemon_v2_pokemoncolor>?
        if let cName = colorName {
            colorMock = Mock<Pokemon_v2_pokemoncolor>(name: cName)
        } else {
            colorMock = nil
        }
        
        let pokemonMockArray: [Mock<Pokemon_v2_pokemon>] = []
        
        let speciesMock = Mock<Pokemon_v2_pokemonspecies>(
            capture_rate: captureRate,
            id: id,
            name: name,
            pokemon_v2_pokemoncolor: colorMock,
            pokemon_v2_pokemons: pokemonMockArray
        )
        
        return await PokemonAPI.PokemonSpeciesQuery.Data.Pokemon_v2_pokemonspecy.from(speciesMock)
    }
    
    func testSearch_Success() async {
        
        let item1 = await Self.makeMockSpecy(id: 25, name: "pikachu", captureRate: 50, colorName: "yellow")
        mockService.result = .success([item1])
        await viewModel.searchPokemon(name: "pik")
        
        XCTAssertTrue(mockService.searchPokemonCalled, "searchPokemon should be called")
        XCTAssertEqual(mockService.lastSearchedName, "pik", "keyword should be lowercased and trimmed")
        XCTAssertEqual(viewModel.list.count, 1, "list should contain one species")
        XCTAssertEqual(viewModel.list.first?.name, "pikachu", "species name should match pikachu")
        XCTAssertFalse(viewModel.showErrorAlert, "error alert should not be shown")
    }
    
    func testSearchPokemon_Failure() async {
        let testError = NSError(domain: "api", code: 999, userInfo: [NSLocalizedDescriptionKey: "网络异常"])
        mockService.result = .failure(testError)
        
        await viewModel.searchPokemon(name: "err")
        
        XCTAssertEqual(mockService.lastSearchedName, "err")
        XCTAssertTrue(viewModel.list.isEmpty)
        XCTAssertTrue(viewModel.showErrorAlert)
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
