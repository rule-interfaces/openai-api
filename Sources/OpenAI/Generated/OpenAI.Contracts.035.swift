import OpenAI_Contracts_3
public import OpenAI_Types

extension OpenAI.Path.FineTuning {
    public struct FineTuningJob: Sendable {
        package let contract: OpenAIContracts.API
        package let fineTuningJobId: String
    }
}

extension OpenAI.Path.FineTuning {
    public func fineTuningJob(_ fineTuningJobId: String) -> OpenAI.Path.FineTuning.FineTuningJob { .init(contract: contract, fineTuningJobId: fineTuningJobId) }
}

extension OpenAI.Path.FineTuning.FineTuningJob {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.get(fineTuningJobId: self.fineTuningJobId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func cancel() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.cancel(fineTuningJobId: self.fineTuningJobId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func pause() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.pause(fineTuningJobId: self.fineTuningJobId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func resume() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.resume(fineTuningJobId: self.fineTuningJobId) }
}
