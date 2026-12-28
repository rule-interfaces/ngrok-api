public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationUser: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: String?
        public var id: String?
        public var identityProvider: Ngrok.IdentityProvider?
        public var lastActive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var providerUserId: String?
        public var uri: String?
        public var username: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: String? = nil,
            id: String? = nil,
            identityProvider: Ngrok.IdentityProvider? = nil,
            lastActive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            providerUserId: String? = nil,
            uri: String? = nil,
            username: String? = nil
        ) {
            self.createdAt = createdAt
            self.email = email
            self.id = id
            self.identityProvider = identityProvider
            self.lastActive = lastActive
            self.lastLogin = lastLogin
            self.name = name
            self.providerUserId = providerUserId
            self.uri = uri
            self.username = username
        }
    }
}
