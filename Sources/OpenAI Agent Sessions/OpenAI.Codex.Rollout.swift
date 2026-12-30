#if Agent
    public import Agent
    public import Byte
    import JSON
    import JSON_Standard_Library_Integration
    public import OpenAI_Types_1

    extension OpenAI.Codex {
        public enum Rollout {}
    }

    extension OpenAI.Codex.Rollout {
        static let folder: File.Path = ".codex" / "sessions"

        public static func folder(in home: File.Directory) -> File.Directory {
            File.Directory(home.path / folder)
        }

        public static let basis = "Local turn lifecycle metadata"

        public static func apply<Bytes: Swift.Collection<Byte>>(_ line: Bytes, to transcript: inout Agent.Transcript) {
            let row: Line
            do throws(DecodingError) {
                row = try JSON.decode(Line.self, from: line)
            } catch {
                return
            }
            let time = row.timestamp?.instant
            if let time, transcript.recorded.map({ time > $0 }) ?? true { transcript.recorded = time }
            if row.type == "session_meta", let payload = row.payload,
                (payload.id ?? payload.session_id).flatMap(Agent.Session.ID.init) == transcript.session.id
            {
                transcript.session.directory = Agent.Session.directory(payload.cwd)
            }
            guard row.type == "event_msg", let payload = row.payload else { return }
            if let changed = transcript.changed {
                guard let time, time >= changed else { return }
            }
            switch payload.type {
            case "task_started":
                transcript.session.state = .working
                transcript.turn = payload.turn_id
                transcript.changed = time

            case "task_complete":
                if transcript.turn == nil || payload.turn_id == transcript.turn {
                    transcript.session.state = .idle
                    transcript.changed = time
                }

            case "waiting_for_input", "waiting_for_approval":
                transcript.session.state = .waitingForUser
                transcript.changed = time

            case "task_paused", "rate_limited":
                transcript.session.state = .paused
                transcript.changed = time

            default: break
            }
        }
    }
#endif
