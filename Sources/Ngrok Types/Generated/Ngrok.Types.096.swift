public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var secrets: [Ngrok.Secret]?
        public var uri: String?

        public init(nextPageUri: String? = nil, secrets: [Ngrok.Secret]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.secrets = secrets
            self.uri = uri
        }
    }
}
