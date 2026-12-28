public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalAccessToken: Hashable, Sendable, JSON.Coded {
        public var acl: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?
        public var token: String?
        public var uri: String?

        public init(
            acl: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scopes: [String]? = nil,
            token: String? = nil,
            uri: String? = nil
        ) {
            self.acl = acl
            self.createdAt = createdAt
            self.description = description
            self.expiresAt = expiresAt
            self.id = id
            self.revokedAt = revokedAt
            self.scopes = scopes
            self.token = token
            self.uri = uri
        }
    }
}
