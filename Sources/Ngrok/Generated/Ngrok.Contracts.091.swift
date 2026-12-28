import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.SshHostCertificates {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.SshHostCertificates {
    public func callAsFunction(_ id: String) -> Ngrok.Path.SshHostCertificates.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.SshHostCertificates.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.SSHHostCertificate { try await self.contract.sshHostCertificates.get(id: self.id) }

    public func update(description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SSHHostCertificate {
        try await self.contract.sshHostCertificates.update(id: self.id, NgrokContracts2.SshHostCertificates.Request.Update(description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.sshHostCertificates.delete(id: self.id) }
}
