public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ref: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var uri: String?

        public init(id: String? = nil, uri: String? = nil) {
            self.id = id
            self.uri = uri
        }
    }
}
