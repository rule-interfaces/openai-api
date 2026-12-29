#if Agent
    import Byte
    import ISO_8601_1
    import OpenAI_Types_1
    import Time

    extension OpenAI.Codex {
        struct Stamp: Decodable {
            var instant: Time.Instant?

            init(from decoder: any Decoder) throws {
                let text = try decoder.singleValueContainer().decode(Swift.String.self)
                do throws(ISO.`8601`.`1`.DateTime.Parser<ArraySlice<Byte>>.Error) {
                    instant = try ISO.`8601`.`1`.DateTime(text).instant
                } catch {
                    instant = nil
                }
            }
        }
    }
#endif
