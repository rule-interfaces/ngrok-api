public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotUserList: Hashable, Sendable, JSON.Coded {
        public var botUsers: [Ngrok.BotUser]?
        public var nextPageUri: String?
        public var uri: String?

        public init(botUsers: [Ngrok.BotUser]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.botUsers = botUsers
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
