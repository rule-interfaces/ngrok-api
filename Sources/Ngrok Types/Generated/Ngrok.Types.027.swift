public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateAuthority: Hashable, Sendable, JSON.Coded {
        public var caPem: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var extendedKeyUsages: [String]?
        public var id: String?
        public var keyUsages: [String]?
        public var metadata: String?
        public var notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subjectCommonName: String?
        public var uri: String?

        public init(
            caPem: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            extendedKeyUsages: [String]? = nil,
            id: String? = nil,
            keyUsages: [String]? = nil,
            metadata: String? = nil,
            notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subjectCommonName: String? = nil,
            uri: String? = nil
        ) {
            self.caPem = caPem
            self.createdAt = createdAt
            self.description = description
            self.extendedKeyUsages = extendedKeyUsages
            self.id = id
            self.keyUsages = keyUsages
            self.metadata = metadata
            self.notAfter = notAfter
            self.notBefore = notBefore
            self.subjectCommonName = subjectCommonName
            self.uri = uri
        }
    }
}
