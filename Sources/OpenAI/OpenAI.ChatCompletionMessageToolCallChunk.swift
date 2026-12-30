extension OpenAI.ChatCompletionMessageToolCallChunk {
    @inlinable
    public static func join(
        _ parts: some Swift.Sequence<Self>
    ) throws(OpenAI.Incomplete) -> [OpenAI.ChatCompletionMessageToolCall] {
        var calls: [(index: Int64, id: String?, name: String?, arguments: String)] = []
        for part in parts {
            let last = calls.lastIndex { $0.index <= part.index }
            let place: Int
            if let last, calls[last].index == part.index {
                place = last
            } else {
                place = last.map { $0 + 1 } ?? 0
                calls.insert((part.index, nil, nil, ""), at: place)
            }
            if calls[place].id == nil { calls[place].id = part.id }
            if let name = part.function?.name { calls[place].name = (calls[place].name ?? "") + name }
            if let arguments = part.function?.arguments { calls[place].arguments += arguments }
        }
        var joined: [OpenAI.ChatCompletionMessageToolCall] = []
        joined.reserveCapacity(calls.count)
        for call in calls {
            guard let id = call.id else { throw .id }
            guard let name = call.name else { throw .name }
            joined.append(.init(id: id, function: .init(name: name, arguments: call.arguments)))
        }
        return joined
    }
}
