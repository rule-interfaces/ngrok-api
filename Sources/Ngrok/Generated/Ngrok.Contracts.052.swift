import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Edges.HttpsStep.Routes.Item { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.HTTPSEdgeRoute { try await self.contract.edges.https.routes.get(edgeId: self.edgeId, id: self.id) }

    public func update(
        backend: Ngrok.EndpointBackendMutate? = nil,
        circuitBreaker: Ngrok.EndpointCircuitBreaker? = nil,
        compression: Ngrok.EndpointCompression? = nil,
        description: String? = nil,
        ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
        match: String? = nil,
        matchType: String? = nil,
        metadata: String? = nil,
        oauth: Ngrok.EndpointOAuth? = nil,
        oidc: Ngrok.EndpointOIDC? = nil,
        requestHeaders: Ngrok.EndpointRequestHeaders? = nil,
        responseHeaders: Ngrok.EndpointResponseHeaders? = nil,
        saml: Ngrok.EndpointSAMLMutate? = nil,
        trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil,
        userAgentFilter: Ngrok.EndpointUserAgentFilter? = nil,
        webhookVerification: Ngrok.EndpointWebhookValidation? = nil,
        websocketTcpConverter: Ngrok.EndpointWebsocketTCPConverter? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdgeRoute {
        try await self.contract.edges.https.routes.update(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.Request.Update(
                backend: backend,
                circuitBreaker: circuitBreaker,
                compression: compression,
                description: description,
                ipRestriction: ipRestriction,
                match: match,
                matchType: matchType,
                metadata: metadata,
                oauth: oauth,
                oidc: oidc,
                requestHeaders: requestHeaders,
                responseHeaders: responseHeaders,
                saml: saml,
                trafficPolicy: trafficPolicy,
                userAgentFilter: userAgentFilter,
                webhookVerification: webhookVerification,
                websocketTcpConverter: websocketTcpConverter
            )
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.delete(edgeId: self.edgeId, id: self.id) }
}
