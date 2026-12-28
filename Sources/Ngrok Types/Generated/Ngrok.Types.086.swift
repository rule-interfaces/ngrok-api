public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSHHostCertificateList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var sshHostCertificates: [Ngrok.SSHHostCertificate]?
        public var uri: String?

        public init(nextPageUri: String? = nil, sshHostCertificates: [Ngrok.SSHHostCertificate]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.sshHostCertificates = sshHostCertificates
            self.uri = uri
        }
    }
}
