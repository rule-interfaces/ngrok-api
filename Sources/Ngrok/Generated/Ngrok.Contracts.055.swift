import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct Compression: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var compression: Ngrok.Path.Edges.HttpsStep.Routes.Item.Compression { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.Compression {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointCompression { try await self.contract.edges.https.routes.compression.get(edgeId: self.edgeId, id: self.id) }

    public func replace(enabled: Bool? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointCompression {
        try await self.contract.edges.https.routes.compression.replace(edgeId: self.edgeId, id: self.id, NgrokContracts1.Edges.Https.Routes.Compression.Request.Replace(enabled: enabled))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.compression.delete(edgeId: self.edgeId, id: self.id) }
}
