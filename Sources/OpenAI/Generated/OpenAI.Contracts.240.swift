public import HTTP
public import HTTP_Router_Interface
public import OpenAI_Contracts_3
public import OpenAI_Types_3
public import OpenAI_Types_5

extension OpenAI.Path.Thread {
    public struct Runs: Sendable {
        package let contract: OpenAIContracts.API
        package let threadId: String
    }
}

extension OpenAI.Path.Thread {
    public var runs: OpenAI.Path.Thread.Runs { .init(contract: contract, threadId: threadId) }
}

extension OpenAI.Path.Thread.Runs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        limit: Int64? = nil,
        order: OpenAIContracts3.Threads.Runs.Request.GetThreadIdQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListRunsResponse {
        try await self.contract.threads.runs.get(threadId: self.threadId, OpenAIContracts3.Threads.Runs.Request.GetThreadIdQuery(limit: limit, order: order, after: after, before: before))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        assistantId: String,
        include: [String]? = nil,
        model: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Model? = nil,
        reasoningEffort: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ReasoningEffort? = nil,
        instructions: String? = nil,
        additionalInstructions: String? = nil,
        additionalMessages: [OpenAI.CreateMessageRequest]? = nil,
        tools: [OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Tools]? = nil,
        metadata: [String: String]? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        maxPromptTokens: Int64? = nil,
        maxCompletionTokens: Int64? = nil,
        truncationStrategy: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.TruncationStrategy? = nil,
        toolChoice: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ToolChoice? = nil,
        parallelToolCalls: Bool? = nil,
        responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.RunObject {
        try await self.contract.threads.runs.create(
            threadId: self.threadId,
            OpenAIContracts3.Threads.Runs.Request.CreateThreadIdQuery(include: include),
            OpenAIContracts3.Threads.Runs.Request.CreateThreadId(
                assistantId: assistantId,
                model: model,
                reasoningEffort: reasoningEffort,
                instructions: instructions,
                additionalInstructions: additionalInstructions,
                additionalMessages: additionalMessages,
                tools: tools,
                metadata: metadata,
                temperature: temperature,
                topP: topP,
                maxPromptTokens: maxPromptTokens,
                maxCompletionTokens: maxCompletionTokens,
                truncationStrategy: truncationStrategy,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                responseFormat: responseFormat
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createStream(
        assistantId: String,
        include: [String]? = nil,
        model: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Model? = nil,
        reasoningEffort: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ReasoningEffort? = nil,
        instructions: String? = nil,
        additionalInstructions: String? = nil,
        additionalMessages: [OpenAI.CreateMessageRequest]? = nil,
        tools: [OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Tools]? = nil,
        metadata: [String: String]? = nil,
        temperature: Double? = nil,
        topP: Double? = nil,
        maxPromptTokens: Int64? = nil,
        maxCompletionTokens: Int64? = nil,
        truncationStrategy: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.TruncationStrategy? = nil,
        toolChoice: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ToolChoice? = nil,
        parallelToolCalls: Bool? = nil,
        responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.AssistantStreamEvent, OpenAI.Failure> {
        try await self.contract.threads.runs.createStream(
            threadId: self.threadId,
            OpenAIContracts3.Threads.Runs.Request.CreateThreadIdQuery(include: include),
            OpenAIContracts3.Threads.Runs.Request.CreateThreadId(
                assistantId: assistantId,
                model: model,
                reasoningEffort: reasoningEffort,
                instructions: instructions,
                additionalInstructions: additionalInstructions,
                additionalMessages: additionalMessages,
                tools: tools,
                metadata: metadata,
                temperature: temperature,
                topP: topP,
                maxPromptTokens: maxPromptTokens,
                maxCompletionTokens: maxCompletionTokens,
                truncationStrategy: truncationStrategy,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                responseFormat: responseFormat
            )
        )
    }
}
