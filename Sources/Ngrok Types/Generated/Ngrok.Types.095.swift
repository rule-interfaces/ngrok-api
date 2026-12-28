public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tunnel: Hashable, Sendable, JSON.Coded {
        public var backends: [Ngrok.Ref]?
        public var endpoint: Ngrok.Ref?
        public var forwardsTo: String?
        public var id: String?
        public var labels: [String: String]?
        public var metadata: String?
        public var proto: String?
        public var publicUrl: String?
        public var region: String?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tunnelSession: Ngrok.Ref?

        public init(
            backends: [Ngrok.Ref]? = nil,
            endpoint: Ngrok.Ref? = nil,
            forwardsTo: String? = nil,
            id: String? = nil,
            labels: [String: String]? = nil,
            metadata: String? = nil,
            proto: String? = nil,
            publicUrl: String? = nil,
            region: String? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tunnelSession: Ngrok.Ref? = nil
        ) {
            self.backends = backends
            self.endpoint = endpoint
            self.forwardsTo = forwardsTo
            self.id = id
            self.labels = labels
            self.metadata = metadata
            self.proto = proto
            self.publicUrl = publicUrl
            self.region = region
            self.startedAt = startedAt
            self.tunnelSession = tunnelSession
        }
    }
}
