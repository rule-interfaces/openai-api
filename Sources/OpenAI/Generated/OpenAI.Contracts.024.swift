public import OpenAI_Contracts_3

extension OpenAI.Path {
    public struct Evals: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var evals: OpenAI.Path.Evals { .init(contract: contract) }
}

extension OpenAI.Path.Evals {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        after: String? = nil,
        limit: Int64? = nil,
        order: OpenAIContracts3.Evals.Request.ListQuery.Order? = nil,
        orderBy: OpenAIContracts3.Evals.Request.ListQuery.OrderBy? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.EvalList {
        try await self.contract.evals.list(OpenAIContracts3.Evals.Request.ListQuery(after: after, limit: limit, order: order, orderBy: orderBy))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        dataSourceConfig: OpenAIContracts3.Evals.Request.Create.DataSourceConfig,
        testingCriteria: [OpenAIContracts3.Evals.Request.Create.TestingCriteria],
        name: String? = nil,
        metadata: [String: String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.Eval {
        try await self.contract.evals.create(OpenAIContracts3.Evals.Request.Create(dataSourceConfig: dataSourceConfig, testingCriteria: testingCriteria, name: name, metadata: metadata))
    }
}
