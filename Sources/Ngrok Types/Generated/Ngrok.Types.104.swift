public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProvider: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var url: String?

        public init(name: String? = nil, url: String? = nil) {
            self.name = name
            self.url = url
        }
    }
}
