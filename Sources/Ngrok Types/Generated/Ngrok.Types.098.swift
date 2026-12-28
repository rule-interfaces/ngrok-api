public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var uri: String?
        public var vaults: [Ngrok.Vault]?

        public init(nextPageUri: String? = nil, uri: String? = nil, vaults: [Ngrok.Vault]? = nil) {
            self.nextPageUri = nextPageUri
            self.uri = uri
            self.vaults = vaults
        }
    }
}
