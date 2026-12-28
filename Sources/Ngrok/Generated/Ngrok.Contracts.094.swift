import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct TlsCertificates: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var tlsCertificates: Ngrok.Path.TlsCertificates { .init(contract: contract) }
}

extension Ngrok.Path.TlsCertificates {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.TLSCertificateList {
        try await self.contract.tlsCertificates.list(NgrokContracts2.TlsCertificates.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(certificatePem: String, privateKeyPem: String, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.TLSCertificate {
        try await self.contract.tlsCertificates.create(
            NgrokContracts2.TlsCertificates.Request.Create(certificatePem: certificatePem, privateKeyPem: privateKeyPem, description: description, metadata: metadata)
        )
    }
}
