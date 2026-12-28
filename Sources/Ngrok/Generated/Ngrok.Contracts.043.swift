import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges {
    public struct Tls: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path.Edges {
    public var tls: Ngrok.Path.Edges.Tls { .init(contract: contract) }
}

extension Ngrok.Path.Edges.Tls {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.TLSEdgeList {
        try await self.contract.edges.tls.list(NgrokContracts1.Edges.Tls.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(
        backend: Ngrok.EndpointBackendMutate? = nil,
        description: String? = nil,
        hostports: [String]? = nil,
        ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
        metadata: String? = nil,
        mutualTls: Ngrok.EndpointMutualTLSMutate? = nil,
        tlsTermination: Ngrok.EndpointTLSTermination? = nil,
        trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.TLSEdge {
        try await self.contract.edges.tls.create(
            NgrokContracts1.Edges.Tls.Request.Create(
                backend: backend,
                description: description,
                hostports: hostports,
                ipRestriction: ipRestriction,
                metadata: metadata,
                mutualTls: mutualTls,
                tlsTermination: tlsTermination,
                trafficPolicy: trafficPolicy
            )
        )
    }
}
