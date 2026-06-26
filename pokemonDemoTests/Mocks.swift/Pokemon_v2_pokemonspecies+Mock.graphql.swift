// @generated
// This file was automatically generated and should not be edited.

import ApolloTestSupport
@testable import pokemonDemo

nonisolated public final class Pokemon_v2_pokemonspecies: MockObject {
  public static let objectType: ApolloAPI.Object = PokemonAPI.Objects.Pokemon_v2_pokemonspecies
  public static let _mockFields = MockFields()
  public typealias MockValueCollectionType = Array<Mock<Pokemon_v2_pokemonspecies>>

  public struct MockFields: Sendable {
    @Field<Int>("capture_rate") public var capture_rate
    @Field<Int>("id") public var id
    @Field<String>("name") public var name
    @Field<Pokemon_v2_pokemoncolor>("pokemon_v2_pokemoncolor") public var pokemon_v2_pokemoncolor
    @Field<[Pokemon_v2_pokemon]>("pokemon_v2_pokemons") public var pokemon_v2_pokemons
  }
}

public extension Mock where O == Pokemon_v2_pokemonspecies {
  convenience init(
    capture_rate: Int? = nil,
    id: Int = 0,
    name: String = "",
    pokemon_v2_pokemoncolor: Mock<Pokemon_v2_pokemoncolor>? = nil,
    pokemon_v2_pokemons: [Mock<Pokemon_v2_pokemon>] = []
  ) {
    self.init()
    _setScalar(capture_rate, for: \.capture_rate)
    _setScalar(id, for: \.id)
    _setScalar(name, for: \.name)
    _setEntity(pokemon_v2_pokemoncolor, for: \.pokemon_v2_pokemoncolor)
    _setList(pokemon_v2_pokemons, for: \.pokemon_v2_pokemons)
  }
}
