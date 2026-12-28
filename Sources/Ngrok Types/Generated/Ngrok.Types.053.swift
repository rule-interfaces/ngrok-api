public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPSEdge: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var hostports: [String]?
        public var id: String?
        public var metadata: String?
        public var mutualTls: Ngrok.EndpointMutualTLS?
        public var routes: [Ngrok.HTTPSEdgeRoute]?
        public var tlsTermination: Ngrok.EndpointTLSTermination?
        public var uri: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            hostports: [String]? = nil,
            id: String? = nil,
            metadata: String? = nil,
            mutualTls: Ngrok.EndpointMutualTLS? = nil,
            routes: [Ngrok.HTTPSEdgeRoute]? = nil,
            tlsTermination: Ngrok.EndpointTLSTermination? = nil,
            uri: String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.hostports = hostports
            self.id = id
            self.metadata = metadata
            self.mutualTls = mutualTls
            self.routes = routes
            self.tlsTermination = tlsTermination
            self.uri = uri
        }
    }
}
