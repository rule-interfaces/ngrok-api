import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Https.Item {
    public struct TlsTermination: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Https.Item {
    public var tlsTermination: Ngrok.Path.Edges.Https.Item.TlsTermination { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Https.Item.TlsTermination {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointTLSTermination { try await self.contract.edges.https.tlsTermination.get(id: self.id) }

    public func replace(enabled: Bool? = nil, minVersion: String? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointTLSTermination {
        try await self.contract.edges.https.tlsTermination.replace(id: self.id, NgrokContracts1.Edges.Https.TlsTermination.Request.Replace(enabled: enabled, minVersion: minVersion))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.tlsTermination.delete(id: self.id) }
}
