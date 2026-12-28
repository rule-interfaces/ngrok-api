import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Tcp.Item {
    public struct Backend: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Tcp.Item {
    public var backend: Ngrok.Path.Edges.Tcp.Item.Backend { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Tcp.Item.Backend {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointBackend { try await self.contract.edges.tcp.backend.get(id: self.id) }

    public func replace(backendId: String? = nil, enabled: Bool? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointBackend {
        try await self.contract.edges.tcp.backend.replace(id: self.id, NgrokContracts1.Edges.Tcp.Backend.Request.Replace(backendId: backendId, enabled: enabled))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.tcp.backend.delete(id: self.id) }
}
