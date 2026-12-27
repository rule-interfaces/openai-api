#if Agent
    import OpenAI_Types_1

    extension OpenAI.Codex.Name {
        struct Line: Decodable {
            var id: Swift.String
            var thread_name: Swift.String
        }
    }
#endif
