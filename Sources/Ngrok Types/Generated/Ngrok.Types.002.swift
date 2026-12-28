public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalAccessTokenList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var tokens: [Ngrok.PersonalAccessToken]?
        public var uri: String?

        public init(nextPageUri: String? = nil, tokens: [Ngrok.PersonalAccessToken]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.tokens = tokens
            self.uri = uri
        }
    }
}
