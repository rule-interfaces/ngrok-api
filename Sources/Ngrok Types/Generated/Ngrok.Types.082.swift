public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSHCertificateAuthorityList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var sshCertificateAuthorities: [Ngrok.SSHCertificateAuthority]?
        public var uri: String?

        public init(nextPageUri: String? = nil, sshCertificateAuthorities: [Ngrok.SSHCertificateAuthority]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.sshCertificateAuthorities = sshCertificateAuthorities
            self.uri = uri
        }
    }
}
