#if Agent
    import OpenAI_Types_1

    extension OpenAI.Codex.Rollout {
        struct Payload: Decodable {
            var type: Swift.String?
            var id: Swift.String?
            var session_id: Swift.String?
            var cwd: Swift.String?
            var turn_id: Swift.String?
        }
    }
#endif
