import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.CertificateAuthorities {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.CertificateAuthorities {
    public func callAsFunction(_ id: String) -> Ngrok.Path.CertificateAuthorities.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.CertificateAuthorities.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.CertificateAuthority { try await self.contract.certificateAuthorities.get(id: self.id) }

    public func update(description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.CertificateAuthority {
        try await self.contract.certificateAuthorities.update(id: self.id, NgrokContracts1.CertificateAuthorities.Request.Update(description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.certificateAuthorities.delete(id: self.id) }
}
