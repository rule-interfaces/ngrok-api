public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPRestrictionList: Hashable, Sendable, JSON.Coded {
        public var ipRestrictions: [Ngrok.IPRestriction]?
        public var nextPageUri: String?
        public var uri: String?

        public init(ipRestrictions: [Ngrok.IPRestriction]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.ipRestrictions = ipRestrictions
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
