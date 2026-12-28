public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSHCredentialList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var sshCredentials: [Ngrok.SSHCredential]?
        public var uri: String?

        public init(nextPageUri: String? = nil, sshCredentials: [Ngrok.SSHCredential]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.sshCredentials = sshCredentials
            self.uri = uri
        }
    }
}
