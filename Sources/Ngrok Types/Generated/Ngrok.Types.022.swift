public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WeightedBackendList: Hashable, Sendable, JSON.Coded {
        public var backends: [Ngrok.WeightedBackend]?
        public var nextPageUri: String?
        public var uri: String?

        public init(backends: [Ngrok.WeightedBackend]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.backends = backends
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
