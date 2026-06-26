// @generated
// This file was automatically generated and should not be edited.

import ApolloTestSupport
@testable import pokemonDemo

nonisolated public final class Pokemon_v2_ability: MockObject {
  public static let objectType: ApolloAPI.Object = PokemonAPI.Objects.Pokemon_v2_ability
  public static let _mockFields = MockFields()
  public typealias MockValueCollectionType = Array<Mock<Pokemon_v2_ability>>

  public struct MockFields: Sendable {
    @Field<String>("name") public var name
  }
}

public extension Mock where O == Pokemon_v2_ability {
  convenience init(
    name: String = ""
  ) {
    self.init()
    _setScalar(name, for: \.name)
  }
}
