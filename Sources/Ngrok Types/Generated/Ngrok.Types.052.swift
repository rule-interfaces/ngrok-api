public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointTLSTerminationAtEdge: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var minVersion: String?

        public init(enabled: Bool? = nil, minVersion: String? = nil) {
            self.enabled = enabled
            self.minVersion = minVersion
        }
    }
}
