public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceUserList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var serviceUsers: [Ngrok.ServiceUser]?
        public var uri: String?

        public init(nextPageUri: String? = nil, serviceUsers: [Ngrok.ServiceUser]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.serviceUsers = serviceUsers
            self.uri = uri
        }
    }
}
