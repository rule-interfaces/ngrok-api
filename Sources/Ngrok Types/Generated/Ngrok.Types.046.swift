public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointSAMLMutate: Hashable, Sendable, JSON.Coded {
        public var allowIdpInitiated: Bool?
        public var authorizedGroups: [String]?
        public var cookiePrefix: String?
        public var enabled: Bool?
        public var forceAuthn: Bool?
        public var idpMetadata: String?
        public var inactivityTimeout: Int64?
        public var maximumDuration: Int64?
        public var nameidFormat: String?
        public var optionsPassthrough: Bool?

        public init(
            allowIdpInitiated: Bool? = nil,
            authorizedGroups: [String]? = nil,
            cookiePrefix: String? = nil,
            enabled: Bool? = nil,
            forceAuthn: Bool? = nil,
            idpMetadata: String? = nil,
            inactivityTimeout: Int64? = nil,
            maximumDuration: Int64? = nil,
            nameidFormat: String? = nil,
            optionsPassthrough: Bool? = nil
        ) {
            self.allowIdpInitiated = allowIdpInitiated
            self.authorizedGroups = authorizedGroups
            self.cookiePrefix = cookiePrefix
            self.enabled = enabled
            self.forceAuthn = forceAuthn
            self.idpMetadata = idpMetadata
            self.inactivityTimeout = inactivityTimeout
            self.maximumDuration = maximumDuration
            self.nameidFormat = nameidFormat
            self.optionsPassthrough = optionsPassthrough
        }
    }
}
