public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPPolicyRuleList: Hashable, Sendable, JSON.Coded {
        public var ipPolicyRules: [Ngrok.IPPolicyRule]?
        public var nextPageUri: String?
        public var uri: String?

        public init(ipPolicyRules: [Ngrok.IPPolicyRule]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.ipPolicyRules = ipPolicyRules
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
