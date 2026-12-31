public import OpenAI_Contracts_2

extension OpenAI.Path.Response {
    public struct InputItems: Sendable {
        package let contract: OpenAIContracts.API
        package let responseId: String
    }
}

extension OpenAI.Path.Response {
    public var inputItems: OpenAI.Path.Response.InputItems { .init(contract: contract, responseId: responseId) }
}

extension OpenAI.Path.Response.InputItems {
    public func listBeta(
        limit: Int64? = nil,
        order: OpenAIContracts2.Responses.InputItems.Request.ListBetaQuery.Order? = nil,
        after: String? = nil,
        include: [OpenAIContracts2.Responses.InputItems.Request.ListBetaQuery.Include]? = nil,
        openaiBeta: [String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.BetaResponseItemList {
        try await self.contract.responses.inputItems.listBeta(
            responseId: self.responseId,
            OpenAIContracts2.Responses.InputItems.Request.ListBetaQuery(limit: limit, order: order, after: after, include: include),
            OpenAIContracts2.Responses.InputItems.Request.ListBetaHeaders(openaiBeta: openaiBeta)
        )
    }

    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts2.Responses.InputItems.Request.ListQuery.Order? = nil,
        after: String? = nil,
        include: [OpenAIContracts2.Responses.InputItems.Request.ListQuery.Include]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ResponseItemList {
        try await self.contract.responses.inputItems.list(
            responseId: self.responseId,
            OpenAIContracts2.Responses.InputItems.Request.ListQuery(limit: limit, order: order, after: after, include: include)
        )
    }
}
