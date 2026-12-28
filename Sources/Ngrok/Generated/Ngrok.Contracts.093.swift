import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.SshUserCertificates {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.SshUserCertificates {
    public func callAsFunction(_ id: String) -> Ngrok.Path.SshUserCertificates.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.SshUserCertificates.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.SSHUserCertificate { try await self.contract.sshUserCertificates.get(id: self.id) }

    public func update(description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SSHUserCertificate {
        try await self.contract.sshUserCertificates.update(id: self.id, NgrokContracts2.SshUserCertificates.Request.Update(description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.sshUserCertificates.delete(id: self.id) }
}
