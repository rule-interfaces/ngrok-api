public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelGroupBackend: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var labels: [String: String]?
        public var metadata: String?
        public var tunnels: [Ngrok.Ref]?
        public var uri: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            labels: [String: String]? = nil,
            metadata: String? = nil,
            tunnels: [Ngrok.Ref]? = nil,
            uri: String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.labels = labels
            self.metadata = metadata
            self.tunnels = tunnels
            self.uri = uri
        }
    }
}
