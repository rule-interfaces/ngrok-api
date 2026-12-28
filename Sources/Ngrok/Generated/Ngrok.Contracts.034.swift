import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges {
    public struct Https: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path.Edges {
    public var https: Ngrok.Path.Edges.Https { .init(contract: contract) }
}

extension Ngrok.Path.Edges.Https {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdgeList {
        try await self.contract.edges.https.list(NgrokContracts1.Edges.Https.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(
        description: String? = nil,
        hostports: [String]? = nil,
        metadata: String? = nil,
        mutualTls: Ngrok.EndpointMutualTLSMutate? = nil,
        tlsTermination: Ngrok.EndpointTLSTerminationAtEdge? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdge {
        try await self.contract.edges.https.create(
            NgrokContracts1.Edges.Https.Request.Create(description: description, hostports: hostports, metadata: metadata, mutualTls: mutualTls, tlsTermination: tlsTermination)
        )
    }
}
