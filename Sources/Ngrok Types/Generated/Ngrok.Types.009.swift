public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSessionList: Hashable, Sendable, JSON.Coded {
        public var applicationSessions: [Ngrok.ApplicationSession]?
        public var nextPageUri: String?
        public var uri: String?

        public init(applicationSessions: [Ngrok.ApplicationSession]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.applicationSessions = applicationSessions
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
