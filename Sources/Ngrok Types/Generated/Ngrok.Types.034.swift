public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointOAuth: Hashable, Sendable, JSON.Coded {
        public var authCheckInterval: Int64?
        public var cookiePrefix: String?
        public var enabled: Bool?
        public var inactivityTimeout: Int64?
        public var maximumDuration: Int64?
        public var optionsPassthrough: Bool?
        public var provider: Ngrok.EndpointOAuthProvider?

        @inline(never)
        public init(
            authCheckInterval: Int64? = nil,
            cookiePrefix: String? = nil,
            enabled: Bool? = nil,
            inactivityTimeout: Int64? = nil,
            maximumDuration: Int64? = nil,
            optionsPassthrough: Bool? = nil,
            provider: Ngrok.EndpointOAuthProvider? = nil
        ) {
            self.authCheckInterval = authCheckInterval
            self.cookiePrefix = cookiePrefix
            self.enabled = enabled
            self.inactivityTimeout = inactivityTimeout
            self.maximumDuration = maximumDuration
            self.optionsPassthrough = optionsPassthrough
            self.provider = provider
        }
    }
}
