public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPPolicyRule: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var cidr: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var ipPolicy: Ngrok.Ref?
        public var metadata: String?
        public var uri: String?

        public init(
            action: String? = nil,
            cidr: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            ipPolicy: Ngrok.Ref? = nil,
            metadata: String? = nil,
            uri: String? = nil
        ) {
            self.action = action
            self.cidr = cidr
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.ipPolicy = ipPolicy
            self.metadata = metadata
            self.uri = uri
        }
    }
}
