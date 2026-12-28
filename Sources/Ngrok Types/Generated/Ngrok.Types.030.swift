public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointBackend: Hashable, Sendable, JSON.Coded {
        public var backend: Ngrok.Ref?
        public var enabled: Bool?

        public init(backend: Ngrok.Ref? = nil, enabled: Bool? = nil) {
            self.backend = backend
            self.enabled = enabled
        }
    }
}
