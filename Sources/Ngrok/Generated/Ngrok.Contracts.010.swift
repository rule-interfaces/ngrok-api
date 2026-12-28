import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.ApiKeys {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.ApiKeys {
    public func callAsFunction(_ id: String) -> Ngrok.Path.ApiKeys.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.ApiKeys.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.APIKey { try await self.contract.apiKeys.get(id: self.id) }

    public func update(description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.APIKey {
        try await self.contract.apiKeys.update(id: self.id, NgrokContracts1.ApiKeys.Request.Update(description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.apiKeys.delete(id: self.id) }
}
