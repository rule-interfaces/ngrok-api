import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct WebhookVerification: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var webhookVerification: Ngrok.Path.Edges.HttpsStep.Routes.Item.WebhookVerification { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.WebhookVerification {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointWebhookValidation { try await self.contract.edges.https.routes.webhookVerification.get(edgeId: self.edgeId, id: self.id) }

    public func replace(enabled: Bool? = nil, provider: String? = nil, secret: String? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointWebhookValidation {
        try await self.contract.edges.https.routes.webhookVerification.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.WebhookVerification.Request.Replace(enabled: enabled, provider: provider, secret: secret)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.webhookVerification.delete(edgeId: self.edgeId, id: self.id) }
}
