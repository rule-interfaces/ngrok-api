public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSHUserCertificate: Hashable, Sendable, JSON.Coded {
        public var certificate: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var criticalOptions: [String: String]?
        public var description: String?
        public var extensions: [String: String]?
        public var id: String?
        public var keyType: String?
        public var metadata: String?
        public var principals: [String]?
        public var publicKey: String?
        public var sshCertificateAuthorityId: String?
        public var uri: String?
        public var validAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            certificate: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            criticalOptions: [String: String]? = nil,
            description: String? = nil,
            extensions: [String: String]? = nil,
            id: String? = nil,
            keyType: String? = nil,
            metadata: String? = nil,
            principals: [String]? = nil,
            publicKey: String? = nil,
            sshCertificateAuthorityId: String? = nil,
            uri: String? = nil,
            validAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certificate = certificate
            self.createdAt = createdAt
            self.criticalOptions = criticalOptions
            self.description = description
            self.extensions = extensions
            self.id = id
            self.keyType = keyType
            self.metadata = metadata
            self.principals = principals
            self.publicKey = publicKey
            self.sshCertificateAuthorityId = sshCertificateAuthorityId
            self.uri = uri
            self.validAfter = validAfter
            self.validUntil = validUntil
        }
    }
}
