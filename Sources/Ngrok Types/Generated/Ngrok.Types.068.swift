public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPPolicyList: Hashable, Sendable, JSON.Coded {
        public var ipPolicies: [Ngrok.IPPolicy]?
        public var nextPageUri: String?
        public var uri: String?

        public init(ipPolicies: [Ngrok.IPPolicy]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.ipPolicies = ipPolicies
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
