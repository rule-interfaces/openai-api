#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import JSON
    import OpenAI_Types_1
    import Testing

    extension Allocations {
        static let word = [Byte](utf8: #""on""#)

        @Test
        func `alternatives read a word from its tokens`() {
            let alternatives = OpenAI.Alternatives<Swift.Bool>(
                read: { (json) throws(JSON.Error) in json.string == "on" },
                write: { (value) throws(JSON.Error) in JSON.string(value ? "on" : "off") }
            )
            Self.record("OpenAI.Alternatives.parse(_:)", expected: 0) {
                let span = Self.word.span
                var events = JSON.Span.Stream(span)
                do throws(JSON.Error) {
                    Benchmark.consume(try alternatives.parse(&events))
                } catch {
                    Issue.record(error)
                }
            }
        }
    }
#endif
