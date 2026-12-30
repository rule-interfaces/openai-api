#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import OpenAI_Types_1
    import Testing

    extension Allocations {
        @Test
        func `the shape of a value encoded as JSON text is one box`() {
            Self.record("OpenAI.Encoded.Fields.shape", expected: 1) { Benchmark.consume(OpenAI.Encoded<Swift.String>.fields.shape) }
        }

        @Test
        func `a value is written as JSON into one buffer`() {
            let output = OpenAI.Encoded("a")
            var node = Form.Node.value("")
            Self.record("OpenAI.Encoded.Fields.serialize(_:into:)", expected: 1) {
                do throws(Form.Error) {
                    try OpenAI.Encoded<Swift.String>.fields.serialize(output, into: &node)
                } catch {
                    Issue.record(error)
                }
            }
            Benchmark.consume(node)
        }
    }
#endif
