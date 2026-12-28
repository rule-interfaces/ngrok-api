public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedDomain: Hashable, Sendable, JSON.Coded {
        public var acmeChallengeCnameTarget: String?
        public var certificate: Ngrok.Ref?
        public var certificateManagementPolicy: Ngrok.ReservedDomainCertPolicy?
        public var certificateManagementStatus: Ngrok.ReservedDomainCertStatus?
        public var cnameTarget: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var domain: String?
        public var id: String?
        public var metadata: String?
        public var region: String?
        public var resolvesTo: [Ngrok.ReservedDomainResolvesToEntry]?
        public var uri: String?

        public init(
            acmeChallengeCnameTarget: String? = nil,
            certificate: Ngrok.Ref? = nil,
            certificateManagementPolicy: Ngrok.ReservedDomainCertPolicy? = nil,
            certificateManagementStatus: Ngrok.ReservedDomainCertStatus? = nil,
            cnameTarget: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            domain: String? = nil,
            id: String? = nil,
            metadata: String? = nil,
            region: String? = nil,
            resolvesTo: [Ngrok.ReservedDomainResolvesToEntry]? = nil,
            uri: String? = nil
        ) {
            self.acmeChallengeCnameTarget = acmeChallengeCnameTarget
            self.certificate = certificate
            self.certificateManagementPolicy = certificateManagementPolicy
            self.certificateManagementStatus = certificateManagementStatus
            self.cnameTarget = cnameTarget
            self.createdAt = createdAt
            self.description = description
            self.domain = domain
            self.id = id
            self.metadata = metadata
            self.region = region
            self.resolvesTo = resolvesTo
            self.uri = uri
        }
    }
}
