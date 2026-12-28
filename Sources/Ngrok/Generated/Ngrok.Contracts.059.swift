import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct RequestHeaders: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var requestHeaders: Ngrok.Path.Edges.HttpsStep.Routes.Item.RequestHeaders { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.RequestHeaders {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointRequestHeaders { try await self.contract.edges.https.routes.requestHeaders.get(edgeId: self.edgeId, id: self.id) }

    public func replace(add: [String: String]? = nil, enabled: Bool? = nil, remove: [String]? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointRequestHeaders {
        try await self.contract.edges.https.routes.requestHeaders.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.RequestHeaders.Request.Replace(add: add, enabled: enabled, remove: remove)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.requestHeaders.delete(edgeId: self.edgeId, id: self.id) }
}
