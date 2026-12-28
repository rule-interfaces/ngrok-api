import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct TrafficPolicy: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var trafficPolicy: Ngrok.Path.Edges.HttpsStep.Routes.Item.TrafficPolicy { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.TrafficPolicy {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointTrafficPolicy { try await self.contract.edges.https.routes.trafficPolicy.get(edgeId: self.edgeId, id: self.id) }

    public func replace(enabled: Bool? = nil, value: String? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointTrafficPolicy {
        try await self.contract.edges.https.routes.trafficPolicy.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.TrafficPolicy.Request.Replace(enabled: enabled, value: value)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.trafficPolicy.delete(edgeId: self.edgeId, id: self.id) }
}
