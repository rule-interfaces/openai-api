#if Agent
    public import Agent
    public import OpenAI_Types_1

    extension OpenAI {
        public enum Codex {}
    }

    extension OpenAI.Codex {
        public static let provider = Agent.Session.Provider(rawValue: "codex")

        public static let variables = ["CODEX_THREAD_ID"]
    }
#endif
