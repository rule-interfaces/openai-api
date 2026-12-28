#if Agent
    import OpenAI_Types_1
    import Time

    extension OpenAI.Codex {
        struct Stamp: Decodable {
            var instant: Time.Instant?

            init(from decoder: any Decoder) throws {
                instant = OpenAI.Codex.instant(try decoder.singleValueContainer().decode(Swift.String.self))
            }
        }
    }
#endif
