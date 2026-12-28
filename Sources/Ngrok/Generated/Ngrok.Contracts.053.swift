import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct Backend: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var backend: Ngrok.Path.Edges.HttpsStep.Routes.Item.Backend { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.Backend {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointBackend { try await self.contract.edges.https.routes.backend.get(edgeId: self.edgeId, id: self.id) }

    public func replace(backendId: String? = nil, enabled: Bool? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointBackend {
        try await self.contract.edges.https.routes.backend.replace(edgeId: self.edgeId, id: self.id, NgrokContracts1.Edges.Https.Routes.Backend.Request.Replace(backendId: backendId, enabled: enabled))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.backend.delete(edgeId: self.edgeId, id: self.id) }
}
