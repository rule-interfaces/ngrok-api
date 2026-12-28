public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPResponseBackendList: Hashable, Sendable, JSON.Coded {
        public var backends: [Ngrok.HTTPResponseBackend]?
        public var nextPageUri: String?
        public var uri: String?

        public init(backends: [Ngrok.HTTPResponseBackend]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.backends = backends
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
