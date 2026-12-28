public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReport: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hostnames: [Ngrok.AbuseReportHostname]?
        public var id: String?
        public var metadata: String?
        public var status: String?
        public var uri: String?
        public var urls: [String]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostnames: [Ngrok.AbuseReportHostname]? = nil,
            id: String? = nil,
            metadata: String? = nil,
            status: String? = nil,
            uri: String? = nil,
            urls: [String]? = nil
        ) {
            self.createdAt = createdAt
            self.hostnames = hostnames
            self.id = id
            self.metadata = metadata
            self.status = status
            self.uri = uri
            self.urls = urls
        }
    }
}
