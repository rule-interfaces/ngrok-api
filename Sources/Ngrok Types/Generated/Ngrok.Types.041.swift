public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointUserAgentFilter: Hashable, Sendable, JSON.Coded {
        public var allow: [String]?
        public var deny: [String]?
        public var enabled: Bool?

        public init(allow: [String]? = nil, deny: [String]? = nil, enabled: Bool? = nil) {
            self.allow = allow
            self.deny = deny
            self.enabled = enabled
        }
    }
}
