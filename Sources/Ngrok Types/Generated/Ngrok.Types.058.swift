public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointList: Hashable, Sendable, JSON.Coded {
        public var endpoints: [Ngrok.Endpoint]?
        public var nextPageUri: String?
        public var uri: String?

        public init(endpoints: [Ngrok.Endpoint]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.endpoints = endpoints
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
