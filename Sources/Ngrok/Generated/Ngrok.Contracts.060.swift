import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct ResponseHeaders: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var responseHeaders: Ngrok.Path.Edges.HttpsStep.Routes.Item.ResponseHeaders { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.ResponseHeaders {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointResponseHeaders { try await self.contract.edges.https.routes.responseHeaders.get(edgeId: self.edgeId, id: self.id) }

    public func replace(add: [String: String]? = nil, enabled: Bool? = nil, remove: [String]? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointResponseHeaders {
        try await self.contract.edges.https.routes.responseHeaders.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Request.Replace(add: add, enabled: enabled, remove: remove)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.responseHeaders.delete(edgeId: self.edgeId, id: self.id) }
}
