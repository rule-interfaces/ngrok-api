public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TLSEdgeList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var tlsEdges: [Ngrok.TLSEdge]?
        public var uri: String?

        public init(nextPageUri: String? = nil, tlsEdges: [Ngrok.TLSEdge]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.tlsEdges = tlsEdges
            self.uri = uri
        }
    }
}
