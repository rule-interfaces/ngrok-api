import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Backends.Weighted {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Backends.Weighted {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Backends.Weighted.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Backends.Weighted.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.WeightedBackend { try await self.contract.backends.weighted.get(id: self.id) }

    public func update(backends: [String: Int64]? = nil, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.WeightedBackend {
        try await self.contract.backends.weighted.update(id: self.id, NgrokContracts1.Backends.Weighted.Request.Update(backends: backends, description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.backends.weighted.delete(id: self.id) }
}
