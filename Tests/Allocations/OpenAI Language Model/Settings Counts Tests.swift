#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Language_Model
    import OpenAI
    import OpenAI_Language_Model
    import OpenAI_Test_Support
    import Testing

    extension Allocations {
        static let settings = OpenAI.API.Chat.Completions.Settings(model: "gpt-test", limit: 256)

        static let turn = Language.Model.Turn(instructions: "Answer briefly.", entries: [.person("What is a tarn?")])

        static let completions = OpenAI.API.answering(
            OpenAI.CreateChatCompletionResponse(
                id: "chatcmpl-1",
                choices: [.init(finishReason: .stop, index: 0, message: .init(content: "Hi."))],
                created: 1_694_268_190,
                model: "gpt-test"
            )
        ).chat.completions

        @Test
        func `a request holds its messages`() {
            Self.record("OpenAI.API.Chat.Completions.Settings.request(_:)", expected: 8) { Benchmark.consume(Self.settings.request(Self.turn)) }
            Self.record("OpenAI.API.Chat.Completions.Settings.request(streaming:)", expected: 8) {
                Benchmark.consume(Self.settings.request(streaming: Self.turn))
            }
        }

        @Test
        func `the bound of a turn is the length of its request written as JSON`() {
            Self.record("OpenAI.API.Chat.Completions.Settings.bound(_:)", expected: 23) { Benchmark.consume(Self.settings.bound(Self.turn)) }
        }

        @Test
        func `a model holds its closures over the settings and the interface`() {
            Self.record("OpenAI.API.Chat.Completions.Settings.model(over:)", expected: 2) { Benchmark.consume(Self.settings.model(over: Self.completions)) }
            Self.record("OpenAI.API.Chat.Completions.Settings.model(over:text:)", expected: 2) {
                Benchmark.consume(Self.settings.model(over: Self.completions, text: { _ in }))
            }
            Self.record("OpenAI.API.Chat.Completions.Settings.pieces(_:over:)", expected: 2) {
                Benchmark.consume(Self.settings.pieces(Self.turn, over: Self.completions))
            }
        }
    }
#endif
