public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointTrafficPolicy: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var value: String?

        public init(enabled: Bool? = nil, value: String? = nil) {
            self.enabled = enabled
            self.value = value
        }
    }
}
