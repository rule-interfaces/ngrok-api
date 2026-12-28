public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelSession: Hashable, Sendable, JSON.Coded {
        public var agentVersion: String?
        public var credential: Ngrok.Ref?
        public var id: String?
        public var ip: String?
        public var metadata: String?
        public var os: String?
        public var region: String?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var transport: String?
        public var uri: String?

        public init(
            agentVersion: String? = nil,
            credential: Ngrok.Ref? = nil,
            id: String? = nil,
            ip: String? = nil,
            metadata: String? = nil,
            os: String? = nil,
            region: String? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            transport: String? = nil,
            uri: String? = nil
        ) {
            self.agentVersion = agentVersion
            self.credential = credential
            self.id = id
            self.ip = ip
            self.metadata = metadata
            self.os = os
            self.region = region
            self.startedAt = startedAt
            self.transport = transport
            self.uri = uri
        }
    }
}
