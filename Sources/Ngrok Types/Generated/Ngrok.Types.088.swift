public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSHUserCertificateList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var sshUserCertificates: [Ngrok.SSHUserCertificate]?
        public var uri: String?

        public init(nextPageUri: String? = nil, sshUserCertificates: [Ngrok.SSHUserCertificate]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.sshUserCertificates = sshUserCertificates
            self.uri = uri
        }
    }
}
