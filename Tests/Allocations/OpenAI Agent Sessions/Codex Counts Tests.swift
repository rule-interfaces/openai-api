#if (os(macOS) || os(Linux)) && !DEBUG
    import Agent
    import Benchmark
    import Byte
    import File_System
    import OpenAI_Agent_Sessions
    import OpenAI_Types_1
    import Testing
    import Time

    extension Allocations {
        static let home = File.Directory("/home/someone")

        static let named = [Byte](utf8: #"{"id":"00000000-0000-4000-8000-000000000001","thread_name":"Run tests"}"#)

        static let started = [Byte](
            utf8: #"{"type":"event_msg","timestamp":"2026-01-02T03:04:05Z","payload":{"type":"task_started","turn_id":"turn-1"}}"#
        )

        @Test
        func `a path below the home is one new path`() {
            Self.record("OpenAI.Codex.Name.index(in:)", expected: 1) { Benchmark.consume(OpenAI.Codex.Name.index(in: Self.home)) }
            Self.record("OpenAI.Codex.Rollout.folder(in:)", expected: 1) { Benchmark.consume(OpenAI.Codex.Rollout.folder(in: Self.home)) }
        }

        @Test
        func `a reader holds its two paths, and its sessions hold the reader`() {
            Self.record("OpenAI.Codex.Reader.init(home:)", expected: 2) { Benchmark.consume(OpenAI.Codex.Reader(home: Self.home)) }
            Self.record("OpenAI.Codex.sessions(home:clock:)", expected: 3) {
                Benchmark.consume(OpenAI.Codex.sessions(home: Self.home, clock: ContinuousClock()))
            }
        }

        @Test
        func `a line is decoded as JSON`() {
            Self.record("OpenAI.Codex.Name.init(line:)", expected: 94) { Benchmark.consume(OpenAI.Codex.Name(line: Self.named)) }
            var transcript = Agent.Transcript(
                session: Agent.Session(
                    id: Agent.Session.ID("00000000-0000-4000-8000-000000000001")!,
                    provider: OpenAI.Codex.provider,
                    title: "Unnamed",
                    updated: Time.Instant(secondsSinceUnixEpoch: 0),
                    basis: OpenAI.Codex.Rollout.basis
                )
            )
            Self.record("OpenAI.Codex.Rollout.apply(_:to:)", expected: 29) { OpenAI.Codex.Rollout.apply(Self.started, to: &transcript) }
            Benchmark.consume(transcript)
        }
    }
#endif
