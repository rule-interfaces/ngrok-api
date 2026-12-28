import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Tls {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Tls {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Edges.Tls.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Tls.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.TLSEdge { try await self.contract.edges.tls.get(id: self.id) }

    public func update(
        backend: Ngrok.EndpointBackendMutate? = nil,
        description: String? = nil,
        hostports: [String]? = nil,
        ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
        metadata: String? = nil,
        mutualTls: Ngrok.EndpointMutualTLSMutate? = nil,
        tlsTermination: Ngrok.EndpointTLSTermination? = nil,
        trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.TLSEdge {
        try await self.contract.edges.tls.update(
            id: self.id,
            NgrokContracts1.Edges.Tls.Request.Update(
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

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.tls.delete(id: self.id) }
}
