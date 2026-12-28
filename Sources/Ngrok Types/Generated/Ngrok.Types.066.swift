public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSourceReplace: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}
