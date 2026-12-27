#if Agent
    import Agent
    import Byte
    import OpenAI_Agent_Sessions
    import OpenAI_Types_1
    import Testing

    @Suite struct `OpenAI.Codex.Name Tests` {
        @Test func `a line of the index names a thread`() {
            let line = """
                {"id":"00000000-0000-4000-8000-000000000001","thread_name":"Run tests"}
                """
            #expect(OpenAI.Codex.Name(line: [Byte](utf8: line))?.title == "Run tests")
            #expect(OpenAI.Codex.Name(line: [Byte](utf8: "{}")) == nil)
        }
    }
#endif
