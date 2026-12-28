public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateAuthorityList: Hashable, Sendable, JSON.Coded {
        public var certificateAuthorities: [Ngrok.CertificateAuthority]?
        public var nextPageUri: String?
        public var uri: String?

        public init(certificateAuthorities: [Ngrok.CertificateAuthority]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.certificateAuthorities = certificateAuthorities
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
