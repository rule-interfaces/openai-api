#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenAI
    import Testing

    extension Allocations {
        static let chunks: [OpenAI.ChatCompletionMessageToolCallChunk] = [
            .init(index: 0, id: "call_1", function: .init(name: "lookup", arguments: "{")),
            .init(index: 0, function: .init(arguments: "}")),
        ]

        @Test
        func `chunks are joined in one array of open calls and returned in another`() {
            Self.record("OpenAI.ChatCompletionMessageToolCallChunk.join(_:)", expected: 2) {
                do throws(OpenAI.Incomplete) {
                    Benchmark.consume(try OpenAI.ChatCompletionMessageToolCallChunk.join(Self.chunks))
                } catch {
                    Issue.record(error)
                }
            }
        }
    }
#endif
