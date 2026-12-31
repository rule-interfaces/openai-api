public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct SvgReasoningParamForm: Hashable, Sendable, Form.Coded {
        public var effort: OpenAI.SvgReasoningParamForm.Effort?

        public init(effort: OpenAI.SvgReasoningParamForm.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension OpenAI.SvgReasoningParamForm.Effort {
    public var description: String { rawValue }
}

extension OpenAI.SvgReasoningParamForm {
    public enum Effort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
    }
}
