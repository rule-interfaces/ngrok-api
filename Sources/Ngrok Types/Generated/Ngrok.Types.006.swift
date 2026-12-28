public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentIngress: Hashable, Sendable, JSON.Coded {
        public var certificateManagementPolicy: Ngrok.AgentIngressCertPolicy?
        public var certificateManagementStatus: Ngrok.AgentIngressCertStatus?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var domain: String?
        public var id: String?
        public var metadata: String?
        public var nsTargets: [String]?
        public var regionDomains: [String]?
        public var uri: String?

        public init(
            certificateManagementPolicy: Ngrok.AgentIngressCertPolicy? = nil,
            certificateManagementStatus: Ngrok.AgentIngressCertStatus? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            domain: String? = nil,
            id: String? = nil,
            metadata: String? = nil,
            nsTargets: [String]? = nil,
            regionDomains: [String]? = nil,
            uri: String? = nil
        ) {
            self.certificateManagementPolicy = certificateManagementPolicy
            self.certificateManagementStatus = certificateManagementStatus
            self.createdAt = createdAt
            self.description = description
            self.domain = domain
            self.id = id
            self.metadata = metadata
            self.nsTargets = nsTargets
            self.regionDomains = regionDomains
            self.uri = uri
        }
    }
}
