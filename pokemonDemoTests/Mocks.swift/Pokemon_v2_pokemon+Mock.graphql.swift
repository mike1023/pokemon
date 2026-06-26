// @generated
// This file was automatically generated and should not be edited.

import ApolloTestSupport
@testable import pokemonDemo

nonisolated public final class Pokemon_v2_pokemon: MockObject {
  public static let objectType: ApolloAPI.Object = PokemonAPI.Objects.Pokemon_v2_pokemon
  public static let _mockFields = MockFields()
  public typealias MockValueCollectionType = Array<Mock<Pokemon_v2_pokemon>>

  public struct MockFields: Sendable {
    @Field<Int>("id") public var id
    @Field<String>("name") public var name
    @Field<[Pokemon_v2_pokemonability]>("pokemon_v2_pokemonabilities") public var pokemon_v2_pokemonabilities
  }
}

public extension Mock where O == Pokemon_v2_pokemon {
  convenience init(
    id: Int = 0,
    name: String = "",
    pokemon_v2_pokemonabilities: [Mock<Pokemon_v2_pokemonability>] = []
  ) {
    self.init()
    _setScalar(id, for: \.id)
    _setScalar(name, for: \.name)
    _setList(pokemon_v2_pokemonabilities, for: \.pokemon_v2_pokemonabilities)
  }
}
