#if Agent
    import Agent
    import Clock_Concurrency
    import File_System_Test_Support
    import OpenAI_Agent_Sessions
    import OpenAI_Types_1
    import Testing

    @Suite struct `OpenAI.Codex.Reader Tests` {
        static let id = "00000000-0000-4000-8000-000000000001"

        @Test func `names and lifecycle are read, and no conversation`() throws {
            try File.Directory.temporary { home in
                let sessions = File.Directory(OpenAI.Codex.Rollout.folder(in: home).path / "2026")
                try sessions.create.recursive()
                let name = """
                    {"id":"\(Self.id)","thread_name":"Run tests"}

                    """
                try File(OpenAI.Codex.Name.index(in: home)).write.atomic([Byte](utf8: name).span)
                let rollout = """
                    {"type":"session_meta","payload":{"id":"\(Self.id)","cwd":"/project","base_instructions":"SECRET_VALUE"}}
                    {"type":"event_msg","timestamp":"2026-01-02T03:04:05Z","payload":{"type":"task_started","turn_id":"turn-1"}}
                    {"type":"event_msg","timestamp":"2026-01-02T03:04:06Z","payload":{"type":"task_complete","turn_id":"turn-1","last_agent_message":"SECRET_VALUE"}}

                    """
                let path = sessions.path / "rollout-00000000-0000-4000-8000-000000000001.jsonl"
                try File(path).write.atomic([Byte](utf8: rollout).span)
                var reader = OpenAI.Codex.Reader(home: home)
                let session = try #require(reader.read(at: Time.Instant.realtime()).first)
                #expect(session.title == "Run tests")
                #expect(session.state == .idle)
                #expect(session.directory == Agent.Session.directory("/project"))
                #expect(!Swift.String(describing: session).contains("SECRET_VALUE"))
            }
        }

        @Test func `the sessions of a home are read as they are polled`() async throws {
            try await File.Directory.temporary { home in
                let sessions = File.Directory(OpenAI.Codex.Rollout.folder(in: home).path / "2026")
                try sessions.create.recursive()
                let rollout = """
                    {"type":"session_meta","payload":{"id":"\(Self.id)","cwd":"/project"}}

                    """
                try File(sessions.path / "rollout-\(Self.id).jsonl").write.atomic([Byte](utf8: rollout).span)
                var first: [Agent.Session] = []
                for await read in OpenAI.Codex.sessions(home: home, clock: Clock.Test())() {
                    first = read
                    break
                }
                #expect(first.map(\.id.description) == [Self.id])
            }
        }
    }
#endif
