public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelGroupBackendList: Hashable, Sendable, JSON.Coded {
        public var backends: [Ngrok.TunnelGroupBackend]?
        public var nextPageUri: String?
        public var uri: String?

        public init(backends: [Ngrok.TunnelGroupBackend]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.backends = backends
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
