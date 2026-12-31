public import Form
public import Form_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct SvgParamForm: Hashable, Sendable, Form.Coded {
        public var model: String?
        public var reasoning: OpenAI.SvgReasoningParamForm?

        public init(model: String? = nil, reasoning: OpenAI.SvgReasoningParamForm? = nil) {
            self.model = model
            self.reasoning = reasoning
        }
    }
}
