public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointOIDC: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var cookiePrefix: String?
        public var enabled: Bool?
        public var inactivityTimeout: Int64?
        public var issuer: String?
        public var maximumDuration: Int64?
        public var optionsPassthrough: Bool?
        public var scopes: [String]?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            cookiePrefix: String? = nil,
            enabled: Bool? = nil,
            inactivityTimeout: Int64? = nil,
            issuer: String? = nil,
            maximumDuration: Int64? = nil,
            optionsPassthrough: Bool? = nil,
            scopes: [String]? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.cookiePrefix = cookiePrefix
            self.enabled = enabled
            self.inactivityTimeout = inactivityTimeout
            self.issuer = issuer
            self.maximumDuration = maximumDuration
            self.optionsPassthrough = optionsPassthrough
            self.scopes = scopes
        }
    }
}
