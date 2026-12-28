public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserSession: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String?
        public var location: Ngrok.Location?
        public var userAgent: Ngrok.UserAgent?

        public init(ipAddress: String? = nil, location: Ngrok.Location? = nil, userAgent: Ngrok.UserAgent? = nil) {
            self.ipAddress = ipAddress
            self.location = location
            self.userAgent = userAgent
        }
    }
}
