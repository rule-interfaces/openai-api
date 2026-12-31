public import OpenAI_Contracts_4

extension OpenAI.Path.Video {
    public struct Content: Sendable {
        package let contract: OpenAIContracts.API
        package let videoId: String
    }
}

extension OpenAI.Path.Video {
    public var content: OpenAI.Path.Video.Content { .init(contract: contract, videoId: videoId) }
}

extension OpenAI.Path.Video.Content {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(variant: OpenAIContracts4.Videos.Content.Request.GetQuery.Variant? = nil) async throws(OpenAI.Failure) -> String {
        try await self.contract.videos.content.get(videoId: self.videoId, OpenAIContracts4.Videos.Content.Request.GetQuery(variant: variant))
    }
}
