#if Agent
    import OpenAI_Types_1

    extension OpenAI.Codex.Rollout {
        struct Line: Decodable {
            var type: Swift.String
            var timestamp: Swift.String?
            var payload: Payload?
        }
    }
#endif
