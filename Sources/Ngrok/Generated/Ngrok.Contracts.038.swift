import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges {
    public struct Tcp: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path.Edges {
    public var tcp: Ngrok.Path.Edges.Tcp { .init(contract: contract) }
}

extension Ngrok.Path.Edges.Tcp {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.TCPEdgeList {
        try await self.contract.edges.tcp.list(NgrokContracts1.Edges.Tcp.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(
        backend: Ngrok.EndpointBackendMutate? = nil,
        description: String? = nil,
        hostports: [String]? = nil,
        ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
        metadata: String? = nil,
        trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.TCPEdge {
        try await self.contract.edges.tcp.create(
            NgrokContracts1.Edges.Tcp.Request.Create(backend: backend, description: description, hostports: hostports, ipRestriction: ipRestriction, metadata: metadata, trafficPolicy: trafficPolicy)
        )
    }
}
