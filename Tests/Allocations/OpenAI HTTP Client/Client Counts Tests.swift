#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import OpenAI
    import OpenAI_HTTP_Client
    import Testing

    extension Allocations {
        static let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .malformed }

        @Test
        func `a client holds its bearer field and the two steps before the one it wraps`() throws {
            let key = try OpenAI.Key("sk-test")
            Self.record("OpenAI.client(key:base:over:)", expected: 8) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try OpenAI.client(key: key, over: Self.network))
                } catch {
                    Issue.record(error)
                }
            }
        }
    }
#endif
