import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.VaultSecrets {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.VaultSecrets {
    public func callAsFunction(_ id: String) -> Ngrok.Path.VaultSecrets.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.VaultSecrets.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.Secret { try await self.contract.vaultSecrets.get(id: self.id) }

    public func update(description: String? = nil, metadata: String? = nil, name: String? = nil, value: String? = nil) async throws(Ngrok.Failure) -> Ngrok.Secret {
        try await self.contract.vaultSecrets.update(id: self.id, NgrokContracts2.VaultSecrets.Request.Update(description: description, metadata: metadata, name: name, value: value))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.vaultSecrets.delete(id: self.id) }
}
