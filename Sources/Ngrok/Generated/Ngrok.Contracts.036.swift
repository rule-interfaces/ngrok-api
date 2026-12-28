import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Https.Item {
    public struct MutualTls: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Https.Item {
    public var mutualTls: Ngrok.Path.Edges.Https.Item.MutualTls { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Https.Item.MutualTls {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointMutualTLS { try await self.contract.edges.https.mutualTls.get(id: self.id) }

    public func replace(certificateAuthorityIds: [String]? = nil, enabled: Bool? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointMutualTLS {
        try await self.contract.edges.https.mutualTls.replace(id: self.id, NgrokContracts1.Edges.Https.MutualTls.Request.Replace(certificateAuthorityIds: certificateAuthorityIds, enabled: enabled))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.mutualTls.delete(id: self.id) }
}
