import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Tcp {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Tcp {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Edges.Tcp.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Tcp.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.TCPEdge { try await self.contract.edges.tcp.get(id: self.id) }

    public func update(
        backend: Ngrok.EndpointBackendMutate? = nil,
        description: String? = nil,
        hostports: [String]? = nil,
        ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
        metadata: String? = nil,
        trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.TCPEdge {
        try await self.contract.edges.tcp.update(
            id: self.id,
            NgrokContracts1.Edges.Tcp.Request.Update(backend: backend, description: description, hostports: hostports, ipRestriction: ipRestriction, metadata: metadata, trafficPolicy: trafficPolicy)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.tcp.delete(id: self.id) }
}
