import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct UserAgentFilter: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var userAgentFilter: Ngrok.Path.Edges.HttpsStep.Routes.Item.UserAgentFilter { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.UserAgentFilter {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointUserAgentFilter { try await self.contract.edges.https.routes.userAgentFilter.get(edgeId: self.edgeId, id: self.id) }

    public func replace(allow: [String]? = nil, deny: [String]? = nil, enabled: Bool? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointUserAgentFilter {
        try await self.contract.edges.https.routes.userAgentFilter.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Request.Replace(allow: allow, deny: deny, enabled: enabled)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.userAgentFilter.delete(edgeId: self.edgeId, id: self.id) }
}
