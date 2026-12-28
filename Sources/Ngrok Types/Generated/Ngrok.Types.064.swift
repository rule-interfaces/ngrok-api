public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSource: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var uri: String?

        public init(type: String? = nil, uri: String? = nil) {
            self.type = type
            self.uri = uri
        }
    }
}
