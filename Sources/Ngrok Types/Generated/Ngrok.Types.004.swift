public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentIngressList: Hashable, Sendable, JSON.Coded {
        public var ingresses: [Ngrok.AgentIngress]?
        public var nextPageUri: String?
        public var uri: String?

        public init(ingresses: [Ngrok.AgentIngress]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.ingresses = ingresses
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
