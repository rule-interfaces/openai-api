public import OpenAI_Contracts_2

extension OpenAI.Path.Conversation {
    public struct Items: Sendable {
        package let contract: OpenAIContracts.API
        package let conversationId: String
    }
}

extension OpenAI.Path.Conversation {
    public var items: OpenAI.Path.Conversation.Items { .init(contract: contract, conversationId: conversationId) }
}

extension OpenAI.Path.Conversation.Items {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts2.Conversations.Items.Request.ListQuery.Order? = nil,
        after: String? = nil,
        include: [OpenAIContracts2.Conversations.Items.Request.ListQuery.Include]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ConversationItemList {
        try await self.contract.conversations.items.list(
            conversationId: self.conversationId,
            OpenAIContracts2.Conversations.Items.Request.ListQuery(limit: limit, order: order, after: after, include: include)
        )
    }

    public func create(
        items: [OpenAI.ConversationInputItem],
        include: [OpenAIContracts2.Conversations.Items.Request.CreateQuery.Include]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ConversationItemList {
        try await self.contract.conversations.items.create(
            conversationId: self.conversationId,
            OpenAIContracts2.Conversations.Items.Request.CreateQuery(include: include),
            OpenAIContracts2.Conversations.Items.Request.Create(items: items)
        )
    }
}
