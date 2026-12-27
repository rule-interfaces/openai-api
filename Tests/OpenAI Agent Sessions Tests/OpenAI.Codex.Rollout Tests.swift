#if Agent
    import Agent
    import Byte
    import OpenAI_Agent_Sessions
    import OpenAI_Types_1
    import Testing

    @Suite struct `OpenAI.Codex.Rollout Tests` {
        static let id = "00000000-0000-4000-8000-000000000001"

        static func transcript(applying lines: [Swift.String]) throws -> Agent.Transcript {
            var transcript = Agent.Transcript(
                session: Agent.Session(
                    id: try #require(Agent.Session.ID(id)),
                    provider: OpenAI.Codex.provider,
                    title: "Unnamed",
                    updated: Time.Instant(secondsSinceUnixEpoch: 0),
                    basis: OpenAI.Codex.Rollout.basis
                )
            )
            for line in lines { OpenAI.Codex.Rollout.apply([Byte](utf8: line), to: &transcript) }
            return transcript
        }

        static let started = """
            {"type":"event_msg","timestamp":"2026-01-02T03:04:05Z","payload":{"type":"task_started","turn_id":"turn-1"}}
            """

        static let completed = """
            {"type":"event_msg","timestamp":"2026-01-02T03:04:06Z","payload":{"type":"task_complete","turn_id":"turn-1"}}
            """

        @Test func `a turn is working until it completes`() throws {
            #expect(try Self.transcript(applying: [Self.started]).session.state == .working)
            #expect(try Self.transcript(applying: [Self.started, Self.completed]).session.state == .idle)
        }

        @Test func `the session's own first line gives its folder`() throws {
            let meta = """
                {"type":"session_meta","payload":{"id":"\(Self.id)","cwd":"/project"}}
                """
            #expect(try Self.transcript(applying: [meta]).session.directory == Agent.Session.directory("/project"))
        }

        @Test func `a line with a wrongly typed field is dropped, and the state stays`() throws {
            let retyped = """
                {"type":"event_msg","timestamp":"2026-01-02T03:04:06Z","payload":{"type":"task_complete","turn_id":7}}
                """
            #expect(try Self.transcript(applying: [Self.started, retyped]).session.state == .working)
        }
    }
#endif
