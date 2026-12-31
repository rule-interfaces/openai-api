public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    public enum ResponsesAudioInputItem: Hashable, Sendable, JSON.Coded {
        indirect case responsesAudioUserMessage(OpenAI.ResponsesAudioUserMessage)
        indirect case responsesFunctionCallOutputItemParam(OpenAI.ResponsesFunctionCallOutputItemParam)
        indirect case responsesCustomToolCallOutputItemParam(OpenAI.ResponsesCustomToolCallOutputItemParam)
        indirect case inputItem(OpenAI.InputItem)
        indirect case any(OpenAI.VideoInputItemParam)
        indirect case easyInputMessage(OpenAI.EasyInputMessage)
        case other(JSON)
    }
}

extension OpenAI.ResponsesAudioInputItem {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom_tool_call_output") {
                    return .responsesCustomToolCallOutputItemParam(try OpenAI.ResponsesCustomToolCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("user") { return .responsesAudioUserMessage(try OpenAI.ResponsesAudioUserMessage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call_output") {
                    return .responsesFunctionCallOutputItemParam(try OpenAI.ResponsesFunctionCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && OpenAI.has(json, ["role", "content"]) { return .easyInputMessage(try OpenAI.EasyInputMessage.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .inputItem(try OpenAI.InputItem.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .any(try OpenAI.VideoInputItemParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responsesAudioUserMessage(let value): try OpenAI.ResponsesAudioUserMessage.coder.json(value)
                case .responsesFunctionCallOutputItemParam(let value): try OpenAI.ResponsesFunctionCallOutputItemParam.coder.json(value)
                case .responsesCustomToolCallOutputItemParam(let value): try OpenAI.ResponsesCustomToolCallOutputItemParam.coder.json(value)
                case .inputItem(let value): try OpenAI.InputItem.coder.json(value)
                case .any(let value): try OpenAI.VideoInputItemParam.coder.json(value)
                case .easyInputMessage(let value): try OpenAI.EasyInputMessage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
