public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointResponseHeaders: Hashable, Sendable, JSON.Coded {
        public var add: [String: String]?
        public var enabled: Bool?
        public var remove: [String]?

        public init(add: [String: String]? = nil, enabled: Bool? = nil, remove: [String]? = nil) {
            self.add = add
            self.enabled = enabled
            self.remove = remove
        }
    }
}
