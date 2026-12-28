import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.TlsCertificates {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.TlsCertificates {
    public func callAsFunction(_ id: String) -> Ngrok.Path.TlsCertificates.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.TlsCertificates.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.TLSCertificate { try await self.contract.tlsCertificates.get(id: self.id) }

    public func update(description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.TLSCertificate {
        try await self.contract.tlsCertificates.update(id: self.id, NgrokContracts2.TlsCertificates.Request.Update(description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.tlsCertificates.delete(id: self.id) }
}
