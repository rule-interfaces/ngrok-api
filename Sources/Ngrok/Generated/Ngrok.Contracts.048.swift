import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Tls.Item {
    public struct TlsTermination: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Tls.Item {
    public var tlsTermination: Ngrok.Path.Edges.Tls.Item.TlsTermination { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Tls.Item.TlsTermination {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointTLSTermination { try await self.contract.edges.tls.tlsTermination.get(id: self.id) }

    public func replace(enabled: Bool? = nil, minVersion: String? = nil, terminateAt: String? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointTLSTermination {
        try await self.contract.edges.tls.tlsTermination.replace(
            id: self.id,
            NgrokContracts1.Edges.Tls.TlsTermination.Request.Replace(enabled: enabled, minVersion: minVersion, terminateAt: terminateAt)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.tls.tlsTermination.delete(id: self.id) }
}
