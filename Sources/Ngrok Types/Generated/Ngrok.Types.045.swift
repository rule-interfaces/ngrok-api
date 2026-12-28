public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointIPPolicyMutate: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var ipPolicyIds: [String]?

        public init(enabled: Bool? = nil, ipPolicyIds: [String]? = nil) {
            self.enabled = enabled
            self.ipPolicyIds = ipPolicyIds
        }
    }
}
