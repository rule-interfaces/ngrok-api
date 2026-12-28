import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Backends.Static {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Backends.Static {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Backends.Static.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Backends.Static.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.StaticBackend { try await self.contract.backends.`static`.get(id: self.id) }

    public func update(address: String? = nil, description: String? = nil, metadata: String? = nil, tls: Ngrok.StaticBackendTLS? = nil) async throws(Ngrok.Failure) -> Ngrok.StaticBackend {
        try await self.contract.backends.`static`.update(id: self.id, NgrokContracts1.Backends.Static.Request.Update(address: address, description: description, metadata: metadata, tls: tls))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.backends.`static`.delete(id: self.id) }
}
