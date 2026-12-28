public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointIPPolicy: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var ipPolicies: [Ngrok.Ref]?

        public init(enabled: Bool? = nil, ipPolicies: [Ngrok.Ref]? = nil) {
            self.enabled = enabled
            self.ipPolicies = ipPolicies
        }
    }
}
