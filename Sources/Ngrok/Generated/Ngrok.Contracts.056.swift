import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct IpRestriction: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var ipRestriction: Ngrok.Path.Edges.HttpsStep.Routes.Item.IpRestriction { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.IpRestriction {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointIPPolicy { try await self.contract.edges.https.routes.ipRestriction.get(edgeId: self.edgeId, id: self.id) }

    public func replace(enabled: Bool? = nil, ipPolicyIds: [String]? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointIPPolicy {
        try await self.contract.edges.https.routes.ipRestriction.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.IpRestriction.Request.Replace(enabled: enabled, ipPolicyIds: ipPolicyIds)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.ipRestriction.delete(edgeId: self.edgeId, id: self.id) }
}
