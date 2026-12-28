public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelSessionList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var tunnelSessions: [Ngrok.TunnelSession]?
        public var uri: String?

        public init(nextPageUri: String? = nil, tunnelSessions: [Ngrok.TunnelSession]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.tunnelSessions = tunnelSessions
            self.uri = uri
        }
    }
}
