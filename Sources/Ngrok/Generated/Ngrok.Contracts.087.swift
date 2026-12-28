import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.SshCertificateAuthorities {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.SshCertificateAuthorities {
    public func callAsFunction(_ id: String) -> Ngrok.Path.SshCertificateAuthorities.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.SshCertificateAuthorities.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.SSHCertificateAuthority { try await self.contract.sshCertificateAuthorities.get(id: self.id) }

    public func update(description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SSHCertificateAuthority {
        try await self.contract.sshCertificateAuthorities.update(id: self.id, NgrokContracts2.SshCertificateAuthorities.Request.Update(description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.sshCertificateAuthorities.delete(id: self.id) }
}
