public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TCPEdgeList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var tcpEdges: [Ngrok.TCPEdge]?
        public var uri: String?

        public init(nextPageUri: String? = nil, tcpEdges: [Ngrok.TCPEdge]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.tcpEdges = tcpEdges
            self.uri = uri
        }
    }
}
