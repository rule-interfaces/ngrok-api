public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointSAML: Hashable, Sendable, JSON.Coded {
        public var allowIdpInitiated: Bool?
        public var assertionConsumerServiceUrl: String?
        public var authorizedGroups: [String]?
        public var cookiePrefix: String?
        public var enabled: Bool?
        public var entityId: String?
        public var forceAuthn: Bool?
        public var idpMetadata: String?
        public var inactivityTimeout: Int64?
        public var maximumDuration: Int64?
        public var metadataUrl: String?
        public var nameidFormat: String?
        public var optionsPassthrough: Bool?
        public var requestSigningCertificatePem: String?
        public var singleLogoutUrl: String?

        public init(
            allowIdpInitiated: Bool? = nil,
            assertionConsumerServiceUrl: String? = nil,
            authorizedGroups: [String]? = nil,
            cookiePrefix: String? = nil,
            enabled: Bool? = nil,
            entityId: String? = nil,
            forceAuthn: Bool? = nil,
            idpMetadata: String? = nil,
            inactivityTimeout: Int64? = nil,
            maximumDuration: Int64? = nil,
            metadataUrl: String? = nil,
            nameidFormat: String? = nil,
            optionsPassthrough: Bool? = nil,
            requestSigningCertificatePem: String? = nil,
            singleLogoutUrl: String? = nil
        ) {
            self.allowIdpInitiated = allowIdpInitiated
            self.assertionConsumerServiceUrl = assertionConsumerServiceUrl
            self.authorizedGroups = authorizedGroups
            self.cookiePrefix = cookiePrefix
            self.enabled = enabled
            self.entityId = entityId
            self.forceAuthn = forceAuthn
            self.idpMetadata = idpMetadata
            self.inactivityTimeout = inactivityTimeout
            self.maximumDuration = maximumDuration
            self.metadataUrl = metadataUrl
            self.nameidFormat = nameidFormat
            self.optionsPassthrough = optionsPassthrough
            self.requestSigningCertificatePem = requestSigningCertificatePem
            self.singleLogoutUrl = singleLogoutUrl
        }
    }
}
