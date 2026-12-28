public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentIngressCertStatus: Hashable, Sendable, JSON.Coded {
        public var provisioningJob: Ngrok.AgentIngressCertJob?
        public var renewsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(provisioningJob: Ngrok.AgentIngressCertJob? = nil, renewsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.provisioningJob = provisioningJob
            self.renewsAt = renewsAt
        }
    }
}
