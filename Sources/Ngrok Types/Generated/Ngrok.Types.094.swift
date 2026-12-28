public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var tunnels: [Ngrok.Tunnel]?
        public var uri: String?

        public init(nextPageUri: String? = nil, tunnels: [Ngrok.Tunnel]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.tunnels = tunnels
            self.uri = uri
        }
    }
}
