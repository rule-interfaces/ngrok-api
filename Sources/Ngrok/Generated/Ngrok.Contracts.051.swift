import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep {
    public struct Routes: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
    }
}

extension Ngrok.Path.Edges.HttpsStep {
    public var routes: Ngrok.Path.Edges.HttpsStep.Routes { .init(contract: contract, edgeId: edgeId) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes {
    public func create(
        match: String,
        matchType: String,
        backend: Ngrok.EndpointBackendMutate? = nil,
        circuitBreaker: Ngrok.EndpointCircuitBreaker? = nil,
        compression: Ngrok.EndpointCompression? = nil,
        description: String? = nil,
        ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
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
        try await self.contract.edges.https.routes.create(
            edgeId: self.edgeId,
            NgrokContracts1.Edges.Https.Routes.Request.Create(
                match: match,
                matchType: matchType,
                backend: backend,
                circuitBreaker: circuitBreaker,
                compression: compression,
                description: description,
                ipRestriction: ipRestriction,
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
}
