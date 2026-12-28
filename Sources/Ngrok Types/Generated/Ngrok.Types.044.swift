public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointBackendMutate: Hashable, Sendable, JSON.Coded {
        public var backendId: String?
        public var enabled: Bool?

        public init(backendId: String? = nil, enabled: Bool? = nil) {
            self.backendId = backendId
            self.enabled = enabled
        }
    }
}
