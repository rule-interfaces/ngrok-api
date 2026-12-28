public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyList: Hashable, Sendable, JSON.Coded {
        public var keys: [Ngrok.APIKey]?
        public var nextPageUri: String?
        public var uri: String?

        public init(keys: [Ngrok.APIKey]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.keys = keys
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
