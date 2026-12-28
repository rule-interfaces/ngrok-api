public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialList: Hashable, Sendable, JSON.Coded {
        public var credentials: [Ngrok.Credential]?
        public var nextPageUri: String?
        public var uri: String?

        public init(credentials: [Ngrok.Credential]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.credentials = credentials
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
