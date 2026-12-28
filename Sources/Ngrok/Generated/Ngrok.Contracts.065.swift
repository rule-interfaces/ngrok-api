import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct WebsocketTcpConverter: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var websocketTcpConverter: Ngrok.Path.Edges.HttpsStep.Routes.Item.WebsocketTcpConverter { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.WebsocketTcpConverter {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointWebsocketTCPConverter { try await self.contract.edges.https.routes.websocketTcpConverter.get(edgeId: self.edgeId, id: self.id) }

    public func replace(enabled: Bool? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointWebsocketTCPConverter {
        try await self.contract.edges.https.routes.websocketTcpConverter.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter.Request.Replace(enabled: enabled)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.websocketTcpConverter.delete(edgeId: self.edgeId, id: self.id) }
}
