public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPRestriction: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var enforced: Bool?
        public var id: String?
        public var ipPolicies: [Ngrok.Ref]?
        public var metadata: String?
        public var type: String?
        public var uri: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            enforced: Bool? = nil,
            id: String? = nil,
            ipPolicies: [Ngrok.Ref]? = nil,
            metadata: String? = nil,
            type: String? = nil,
            uri: String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.enforced = enforced
            self.id = id
            self.ipPolicies = ipPolicies
            self.metadata = metadata
            self.type = type
            self.uri = uri
        }
    }
}
