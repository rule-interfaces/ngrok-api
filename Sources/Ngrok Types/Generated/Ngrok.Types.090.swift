public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TLSCertificateList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var tlsCertificates: [Ngrok.TLSCertificate]?
        public var uri: String?

        public init(nextPageUri: String? = nil, tlsCertificates: [Ngrok.TLSCertificate]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.tlsCertificates = tlsCertificates
            self.uri = uri
        }
    }
}
