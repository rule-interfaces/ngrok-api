public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationUserList: Hashable, Sendable, JSON.Coded {
        public var applicationUsers: [Ngrok.ApplicationUser]?
        public var nextPageUri: String?
        public var uri: String?

        public init(applicationUsers: [Ngrok.ApplicationUser]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.applicationUsers = applicationUsers
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
