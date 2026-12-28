public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailoverBackendList: Hashable, Sendable, JSON.Coded {
        public var backends: [Ngrok.FailoverBackend]?
        public var nextPageUri: String?
        public var uri: String?

        public init(backends: [Ngrok.FailoverBackend]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.backends = backends
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
