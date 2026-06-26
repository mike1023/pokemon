// @generated
// This file was automatically generated and should not be edited.

import ApolloTestSupport
@testable import pokemonDemo

nonisolated public final class Query_root: MockObject {
  public static let objectType: ApolloAPI.Object = PokemonAPI.Objects.Query_root
  public static let _mockFields = MockFields()
  public typealias MockValueCollectionType = Array<Mock<Query_root>>

  public struct MockFields: Sendable {
    @Field<[Pokemon_v2_pokemonspecies]>("pokemon_v2_pokemonspecies") public var pokemon_v2_pokemonspecies
  }
}

public extension Mock where O == Query_root {
  convenience init(
    pokemon_v2_pokemonspecies: [Mock<Pokemon_v2_pokemonspecies>] = []
  ) {
    self.init()
    _setList(pokemon_v2_pokemonspecies, for: \.pokemon_v2_pokemonspecies)
  }
}
