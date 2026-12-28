public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TLSCertificate: Hashable, Sendable, JSON.Coded {
        public var certificatePem: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var extendedKeyUsages: [String]?
        public var id: String?
        public var issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var issuerCommonName: String?
        public var keyUsages: [String]?
        public var metadata: String?
        public var notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var privateKeyType: String?
        public var serialNumber: String?
        public var subjectAlternativeNames: Ngrok.TLSCertificateSANs?
        public var subjectCommonName: String?
        public var subjectCountry: String?
        public var subjectLocality: String?
        public var subjectOrganization: String?
        public var subjectOrganizationalUnit: String?
        public var subjectProvince: String?
        public var uri: String?

        public init(
            certificatePem: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            extendedKeyUsages: [String]? = nil,
            id: String? = nil,
            issuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            issuerCommonName: String? = nil,
            keyUsages: [String]? = nil,
            metadata: String? = nil,
            notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            privateKeyType: String? = nil,
            serialNumber: String? = nil,
            subjectAlternativeNames: Ngrok.TLSCertificateSANs? = nil,
            subjectCommonName: String? = nil,
            subjectCountry: String? = nil,
            subjectLocality: String? = nil,
            subjectOrganization: String? = nil,
            subjectOrganizationalUnit: String? = nil,
            subjectProvince: String? = nil,
            uri: String? = nil
        ) {
            self.certificatePem = certificatePem
            self.createdAt = createdAt
            self.description = description
            self.extendedKeyUsages = extendedKeyUsages
            self.id = id
            self.issuedAt = issuedAt
            self.issuerCommonName = issuerCommonName
            self.keyUsages = keyUsages
            self.metadata = metadata
            self.notAfter = notAfter
            self.notBefore = notBefore
            self.privateKeyType = privateKeyType
            self.serialNumber = serialNumber
            self.subjectAlternativeNames = subjectAlternativeNames
            self.subjectCommonName = subjectCommonName
            self.subjectCountry = subjectCountry
            self.subjectLocality = subjectLocality
            self.subjectOrganization = subjectOrganization
            self.subjectOrganizationalUnit = subjectOrganizationalUnit
            self.subjectProvince = subjectProvince
            self.uri = uri
        }
    }
}
