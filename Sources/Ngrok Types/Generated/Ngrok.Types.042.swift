public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointWebhookValidation: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var provider: String?
        public var secret: String?

        public init(enabled: Bool? = nil, provider: String? = nil, secret: String? = nil) {
            self.enabled = enabled
            self.provider = provider
            self.secret = secret
        }
    }
}
