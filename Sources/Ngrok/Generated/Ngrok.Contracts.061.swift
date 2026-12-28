import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct Saml: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var saml: Ngrok.Path.Edges.HttpsStep.Routes.Item.Saml { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.Saml {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointSAML { try await self.contract.edges.https.routes.saml.get(edgeId: self.edgeId, id: self.id) }

    public func replace(
        allowIdpInitiated: Bool? = nil,
        authorizedGroups: [String]? = nil,
        cookiePrefix: String? = nil,
        enabled: Bool? = nil,
        forceAuthn: Bool? = nil,
        idpMetadata: String? = nil,
        inactivityTimeout: Int64? = nil,
        maximumDuration: Int64? = nil,
        nameidFormat: String? = nil,
        optionsPassthrough: Bool? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.EndpointSAML {
        try await self.contract.edges.https.routes.saml.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.Saml.Request.Replace(
                allowIdpInitiated: allowIdpInitiated,
                authorizedGroups: authorizedGroups,
                cookiePrefix: cookiePrefix,
                enabled: enabled,
                forceAuthn: forceAuthn,
                idpMetadata: idpMetadata,
                inactivityTimeout: inactivityTimeout,
                maximumDuration: maximumDuration,
                nameidFormat: nameidFormat,
                optionsPassthrough: optionsPassthrough
            )
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.saml.delete(edgeId: self.edgeId, id: self.id) }
}
