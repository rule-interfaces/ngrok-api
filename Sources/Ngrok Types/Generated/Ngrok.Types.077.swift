public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedDomainCertPolicy: Hashable, Sendable, JSON.Coded {
        public var authority: String?
        public var privateKeyType: String?

        public init(authority: String? = nil, privateKeyType: String? = nil) {
            self.authority = authority
            self.privateKeyType = privateKeyType
        }
    }
}
