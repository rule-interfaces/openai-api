public import OpenAI_Contracts_2
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.Responses {
    public struct Compact: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Responses {
    public var compact: OpenAI.Path.Responses.Compact { .init(contract: contract) }
}

extension OpenAI.Path.Responses.Compact {
    public func createBeta(
        model: OpenAI.BetaModelIdsCompaction? = nil,
        input: OpenAI.BetaInputParam? = nil,
        previousResponseId: String? = nil,
        instructions: String? = nil,
        safetyIdentifier: String? = nil,
        tools: [OpenAI.BetaTool]? = nil,
        reasoning: OpenAI.BetaReasoning? = nil,
        image: OpenAI.BetaImageOptionsParam? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: OpenAIContracts2.Responses.Compact.Request.CreateBeta.PromptCacheRetention? = nil,
        promptCacheOptions: OpenAI.BetaPromptCacheOptionsParam? = nil,
        serviceTier: OpenAIContracts2.Responses.Compact.Request.CreateBeta.ServiceTier? = nil,
        openaiBeta: [String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.BetaCompactResource {
        try await self.contract.responses.compact.createBeta(
            OpenAIContracts2.Responses.Compact.Request.CreateBetaHeaders(openaiBeta: openaiBeta),
            OpenAIContracts2.Responses.Compact.Request.CreateBeta(
                model: model,
                input: input,
                previousResponseId: previousResponseId,
                instructions: instructions,
                safetyIdentifier: safetyIdentifier,
                tools: tools,
                reasoning: reasoning,
                image: image,
                promptCacheKey: promptCacheKey,
                promptCacheRetention: promptCacheRetention,
                promptCacheOptions: promptCacheOptions,
                serviceTier: serviceTier
            )
        )
    }

    public func create(
        model: OpenAI.ModelIdsCompaction? = nil,
        input: OpenAI.InputParam? = nil,
        previousResponseId: String? = nil,
        instructions: String? = nil,
        safetyIdentifier: String? = nil,
        tools: [OpenAI.Tool]? = nil,
        reasoning: OpenAI.Reasoning? = nil,
        image: OpenAI.ImageOptionsParam? = nil,
        promptCacheKey: String? = nil,
        promptCacheRetention: OpenAIContracts2.Responses.Compact.Request.Create.PromptCacheRetention? = nil,
        promptCacheOptions: OpenAI.PromptCacheOptionsParam? = nil,
        serviceTier: OpenAIContracts2.Responses.Compact.Request.Create.ServiceTier? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.CompactResource {
        try await self.contract.responses.compact.create(
            OpenAIContracts2.Responses.Compact.Request.Create(
                model: model,
                input: input,
                previousResponseId: previousResponseId,
                instructions: instructions,
                safetyIdentifier: safetyIdentifier,
                tools: tools,
                reasoning: reasoning,
                image: image,
                promptCacheKey: promptCacheKey,
                promptCacheRetention: promptCacheRetention,
                promptCacheOptions: promptCacheOptions,
                serviceTier: serviceTier
            )
        )
    }
}
