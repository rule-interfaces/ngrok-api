public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSHCredential: Hashable, Sendable, JSON.Coded {
        public var acl: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var metadata: String?
        public var ownerId: String?
        public var publicKey: String?
        public var uri: String?

        public init(
            acl: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            metadata: String? = nil,
            ownerId: String? = nil,
            publicKey: String? = nil,
            uri: String? = nil
        ) {
            self.acl = acl
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.metadata = metadata
            self.ownerId = ownerId
            self.publicKey = publicKey
            self.uri = uri
        }
    }
}
