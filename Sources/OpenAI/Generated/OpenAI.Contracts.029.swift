public import OpenAI_Contracts_3

extension OpenAI.Path.FineTuning.Alpha.Graders {
    public struct Validate: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.FineTuning.Alpha.Graders {
    public var validate: OpenAI.Path.FineTuning.Alpha.Graders.Validate { .init(contract: contract) }
}

extension OpenAI.Path.FineTuning.Alpha.Graders.Validate {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(grader: OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Request.Create.Grader) async throws(OpenAI.Failure) -> OpenAI.ValidateGraderResponse {
        try await self.contract.fineTuning.alpha.graders.validate.create(OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Request.Create(grader: grader))
    }
}
