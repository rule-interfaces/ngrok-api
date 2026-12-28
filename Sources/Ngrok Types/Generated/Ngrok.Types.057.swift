public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TLSEdge: Hashable, Sendable, JSON.Coded {
        public var backend: Ngrok.EndpointBackend?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var hostports: [String]?
        public var id: String?
        public var ipRestriction: Ngrok.EndpointIPPolicy?
        public var metadata: String?
        public var mutualTls: Ngrok.EndpointMutualTLS?
        public var tlsTermination: Ngrok.EndpointTLSTermination?
        public var trafficPolicy: Ngrok.EndpointTrafficPolicy?
        public var uri: String?

        public init(
            backend: Ngrok.EndpointBackend? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            hostports: [String]? = nil,
            id: String? = nil,
            ipRestriction: Ngrok.EndpointIPPolicy? = nil,
            metadata: String? = nil,
            mutualTls: Ngrok.EndpointMutualTLS? = nil,
            tlsTermination: Ngrok.EndpointTLSTermination? = nil,
            trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil,
            uri: String? = nil
        ) {
            self.backend = backend
            self.createdAt = createdAt
            self.description = description
            self.hostports = hostports
            self.id = id
            self.ipRestriction = ipRestriction
            self.metadata = metadata
            self.mutualTls = mutualTls
            self.tlsTermination = tlsTermination
            self.trafficPolicy = trafficPolicy
            self.uri = uri
        }
    }
}
