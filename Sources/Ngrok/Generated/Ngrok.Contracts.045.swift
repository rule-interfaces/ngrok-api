import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Tls.Item {
    public struct Backend: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Tls.Item {
    public var backend: Ngrok.Path.Edges.Tls.Item.Backend { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Tls.Item.Backend {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointBackend { try await self.contract.edges.tls.backend.get(id: self.id) }

    public func replace(backendId: String? = nil, enabled: Bool? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointBackend {
        try await self.contract.edges.tls.backend.replace(id: self.id, NgrokContracts1.Edges.Tls.Backend.Request.Replace(backendId: backendId, enabled: enabled))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.tls.backend.delete(id: self.id) }
}
