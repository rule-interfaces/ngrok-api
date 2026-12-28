public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedDomainList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var reservedDomains: [Ngrok.ReservedDomain]?
        public var uri: String?

        public init(nextPageUri: String? = nil, reservedDomains: [Ngrok.ReservedDomain]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.reservedDomains = reservedDomains
            self.uri = uri
        }
    }
}
