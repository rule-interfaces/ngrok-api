import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path {
    public struct CertificateAuthorities: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var certificateAuthorities: Ngrok.Path.CertificateAuthorities { .init(contract: contract) }
}

extension Ngrok.Path.CertificateAuthorities {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.CertificateAuthorityList {
        try await self.contract.certificateAuthorities.list(NgrokContracts1.CertificateAuthorities.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(caPem: String, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.CertificateAuthority {
        try await self.contract.certificateAuthorities.create(NgrokContracts1.CertificateAuthorities.Request.Create(caPem: caPem, description: description, metadata: metadata))
    }
}
