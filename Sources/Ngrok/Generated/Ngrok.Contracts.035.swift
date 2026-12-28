import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Https {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Https {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Edges.Https.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Https.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.HTTPSEdge { try await self.contract.edges.https.get(id: self.id) }

    public func update(
        description: String? = nil,
        hostports: [String]? = nil,
        metadata: String? = nil,
        mutualTls: Ngrok.EndpointMutualTLSMutate? = nil,
        tlsTermination: Ngrok.EndpointTLSTerminationAtEdge? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdge {
        try await self.contract.edges.https.update(
            id: self.id,
            NgrokContracts1.Edges.Https.Request.Update(description: description, hostports: hostports, metadata: metadata, mutualTls: mutualTls, tlsTermination: tlsTermination)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.delete(id: self.id) }
}
