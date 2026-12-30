#if Agent
    public import Agent
    public import Byte
    import JSON
    import JSON_Standard_Library_Integration
    public import OpenAI_Types_1

    extension OpenAI.Codex {
        public struct Name: Equatable, Sendable {
            public var id: Agent.Session.ID
            public var title: Swift.String

            public init(id: Agent.Session.ID, title: Swift.String) {
                self.id = id
                self.title = title
            }
        }
    }

    extension OpenAI.Codex.Name {
        static let index: File.Path = ".codex" / "session_index.jsonl"

        public static func index(in home: File.Directory) -> File.Path {
            home.path / index
        }

        public init?<Bytes: Swift.Collection<Byte>>(line: Bytes) {
            let row: Line
            do throws(DecodingError) {
                row = try JSON.decode(Line.self, from: line)
            } catch {
                return nil
            }
            guard let id = Agent.Session.ID(row.id) else { return nil }
            self.init(id: id, title: Agent.Session.title(cleaning: row.thread_name))
        }
    }

    extension OpenAI.Codex.Name: Swift.Hashable {}
#endif
