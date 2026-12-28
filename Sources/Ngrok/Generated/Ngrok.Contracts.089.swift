import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.SshCredentials {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.SshCredentials {
    public func callAsFunction(_ id: String) -> Ngrok.Path.SshCredentials.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.SshCredentials.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.SSHCredential { try await self.contract.sshCredentials.get(id: self.id) }

    public func update(acl: [String]? = nil, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SSHCredential {
        try await self.contract.sshCredentials.update(id: self.id, NgrokContracts2.SshCredentials.Request.Update(acl: acl, description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.sshCredentials.delete(id: self.id) }
}
