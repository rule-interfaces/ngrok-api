public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedDomainCertJob: Hashable, Sendable, JSON.Coded {
        public var errorCode: String?
        public var msg: String?
        public var retriesAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(errorCode: String? = nil, msg: String? = nil, retriesAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.errorCode = errorCode
            self.msg = msg
            self.retriesAt = retriesAt
            self.startedAt = startedAt
        }
    }
}
