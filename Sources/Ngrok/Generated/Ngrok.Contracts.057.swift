import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct Oauth: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var oauth: Ngrok.Path.Edges.HttpsStep.Routes.Item.Oauth { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.Oauth {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointOAuth { try await self.contract.edges.https.routes.oauth.get(edgeId: self.edgeId, id: self.id) }

    public func replace(
        authCheckInterval: Int64? = nil,
        cookiePrefix: String? = nil,
        enabled: Bool? = nil,
        inactivityTimeout: Int64? = nil,
        maximumDuration: Int64? = nil,
        optionsPassthrough: Bool? = nil,
        provider: Ngrok.EndpointOAuthProvider? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.EndpointOAuth {
        try await self.contract.edges.https.routes.oauth.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.Oauth.Request.Replace(
                authCheckInterval: authCheckInterval,
                cookiePrefix: cookiePrefix,
                enabled: enabled,
                inactivityTimeout: inactivityTimeout,
                maximumDuration: maximumDuration,
                optionsPassthrough: optionsPassthrough,
                provider: provider
            )
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.oauth.delete(edgeId: self.edgeId, id: self.id) }
}
