public import OpenAI_Contracts_3

extension OpenAI.Path {
    public struct Eval: Sendable {
        package let contract: OpenAIContracts.API
        package let evalId: String
    }
}

extension OpenAI.Path {
    public func eval(_ evalId: String) -> OpenAI.Path.Eval { .init(contract: contract, evalId: evalId) }
}

extension OpenAI.Path.Eval {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(OpenAI.Failure) -> OpenAI.Eval { try await self.contract.evals.get(evalId: self.evalId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.Eval {
        try await self.contract.evals.update(evalId: self.evalId, OpenAIContracts3.Evals.Request.Update(name: name, metadata: metadata))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(OpenAI.Failure) -> OpenAIContracts3.Evals.Reply.Delete { try await self.contract.evals.delete(evalId: self.evalId) }
}
