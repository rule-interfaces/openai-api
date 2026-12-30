#if Agent
    public import Agent
    import Byte
    public import File_System
    import Kernel
    public import OpenAI_Types_1
    public import Time

    extension OpenAI.Codex {
        public struct Reader: Sendable {
            var rollouts: Agent.Transcript.Reader
            var index: File.System.Read.Follow
            var names: [Agent.Session.ID: Swift.String] = [:]

            public init(home: File.Directory) {
                self.rollouts = Agent.Transcript.Reader(
                    folder: OpenAI.Codex.Rollout.folder(in: home),
                    provider: OpenAI.Codex.provider,
                    state: .unknown,
                    basis: OpenAI.Codex.Rollout.basis
                ) { line, transcript in
                    OpenAI.Codex.Rollout.apply(line, to: &transcript)
                }
                self.index = File.System.Read.Follow(
                    path: OpenAI.Codex.Name.index(in: home),
                    head: .init(2_097_152),
                    tail: .init(2_097_152)
                )
            }
        }
    }

    extension OpenAI.Codex.Reader {
        public mutating func read(at now: Time.Instant) -> [Agent.Session] {
            do throws(File.System.Read.Follow.Error) {
                for line in try index.advance().lines {
                    if let name = OpenAI.Codex.Name(line: line) { names[name.id] = name.title }
                }
            } catch {
            }
            var sessions = rollouts.read(at: now)
            for place in sessions.indices {
                if let name = names[sessions[place].id] { sessions[place].title = name }
            }
            return sessions
        }
    }
#endif
