public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAgent: Hashable, Sendable, JSON.Coded {
        public var browserName: String?
        public var browserVersion: String?
        public var deviceType: String?
        public var osName: String?
        public var osVersion: String?
        public var raw: String?

        public init(browserName: String? = nil, browserVersion: String? = nil, deviceType: String? = nil, osName: String? = nil, osVersion: String? = nil, raw: String? = nil) {
            self.browserName = browserName
            self.browserVersion = browserVersion
            self.deviceType = deviceType
            self.osName = osName
            self.osVersion = osVersion
            self.raw = raw
        }
    }
}
