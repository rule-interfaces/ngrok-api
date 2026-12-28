public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPSEdgeList: Hashable, Sendable, JSON.Coded {
        public var httpsEdges: [Ngrok.HTTPSEdge]?
        public var nextPageUri: String?
        public var uri: String?

        public init(httpsEdges: [Ngrok.HTTPSEdge]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.httpsEdges = httpsEdges
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
