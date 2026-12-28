import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Backends.TunnelGroup {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Backends.TunnelGroup {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Backends.TunnelGroup.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Backends.TunnelGroup.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.TunnelGroupBackend { try await self.contract.backends.tunnelGroup.get(id: self.id) }

    public func update(description: String? = nil, labels: [String: String]? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.TunnelGroupBackend {
        try await self.contract.backends.tunnelGroup.update(id: self.id, NgrokContracts1.Backends.TunnelGroup.Request.Update(description: description, labels: labels, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.backends.tunnelGroup.delete(id: self.id) }
}
