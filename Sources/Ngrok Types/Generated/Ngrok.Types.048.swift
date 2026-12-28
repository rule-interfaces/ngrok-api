public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointMutualTLS: Hashable, Sendable, JSON.Coded {
        public var certificateAuthorities: [Ngrok.Ref]?
        public var enabled: Bool?

        public init(certificateAuthorities: [Ngrok.Ref]? = nil, enabled: Bool? = nil) {
            self.certificateAuthorities = certificateAuthorities
            self.enabled = enabled
        }
    }
}
