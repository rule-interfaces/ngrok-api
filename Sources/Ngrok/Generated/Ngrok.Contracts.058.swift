import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct Oidc: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var oidc: Ngrok.Path.Edges.HttpsStep.Routes.Item.Oidc { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.Oidc {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointOIDC { try await self.contract.edges.https.routes.oidc.get(edgeId: self.edgeId, id: self.id) }

    public func replace(
        clientId: String? = nil,
        clientSecret: String? = nil,
        cookiePrefix: String? = nil,
        enabled: Bool? = nil,
        inactivityTimeout: Int64? = nil,
        issuer: String? = nil,
        maximumDuration: Int64? = nil,
        optionsPassthrough: Bool? = nil,
        scopes: [String]? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.EndpointOIDC {
        try await self.contract.edges.https.routes.oidc.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.Oidc.Request.Replace(
                clientId: clientId,
                clientSecret: clientSecret,
                cookiePrefix: cookiePrefix,
                enabled: enabled,
                inactivityTimeout: inactivityTimeout,
                issuer: issuer,
                maximumDuration: maximumDuration,
                optionsPassthrough: optionsPassthrough,
                scopes: scopes
            )
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.oidc.delete(edgeId: self.edgeId, id: self.id) }
}
