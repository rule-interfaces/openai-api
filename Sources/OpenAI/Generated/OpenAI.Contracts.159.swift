import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_2

extension OpenAI.Path.Videos {
    public struct Character: Sendable {
        package let contract: OpenAIContracts.API
        package let characterId: String
    }
}

extension OpenAI.Path.Videos {
    public func character(_ characterId: String) -> OpenAI.Path.Videos.Character { .init(contract: contract, characterId: characterId) }
}

extension OpenAI.Path.Videos.Character {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(OpenAI.Failure) -> OpenAI.VideoCharacterResource { try await self.contract.videos.characters.get(characterId: self.characterId) }
}
