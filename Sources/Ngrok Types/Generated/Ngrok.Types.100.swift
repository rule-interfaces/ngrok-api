public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportHostname: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var status: String?

        public init(hostname: String? = nil, status: String? = nil) {
            self.hostname = hostname
            self.status = status
        }
    }
}
