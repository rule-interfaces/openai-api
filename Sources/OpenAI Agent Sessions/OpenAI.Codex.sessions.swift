#if Agent
    public import Agent
    public import File_System
    public import OpenAI_Types_1

    extension OpenAI.Codex {
        public static func sessions<C: _Concurrency::Clock<Duration>>(home: File.Directory, clock: C) -> Agent.Sessions {
            .polling(Reader(home: home), clock: clock) { reader, now in reader.read(at: now) }
        }
    }
#endif
