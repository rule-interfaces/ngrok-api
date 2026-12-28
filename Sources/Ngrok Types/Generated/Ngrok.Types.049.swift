public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointTLSTermination: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var minVersion: String?
        public var terminateAt: String?

        public init(enabled: Bool? = nil, minVersion: String? = nil, terminateAt: String? = nil) {
            self.enabled = enabled
            self.minVersion = minVersion
            self.terminateAt = terminateAt
        }
    }
}
