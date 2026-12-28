import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.Vaults {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Vaults {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Vaults.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Vaults.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.Vault { try await self.contract.vaults.get(id: self.id) }

    public func update(description: String? = nil, metadata: String? = nil, name: String? = nil) async throws(Ngrok.Failure) -> Ngrok.Vault {
        try await self.contract.vaults.update(id: self.id, NgrokContracts2.Vaults.Request.Update(description: description, metadata: metadata, name: name))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.vaults.delete(id: self.id) }
}
