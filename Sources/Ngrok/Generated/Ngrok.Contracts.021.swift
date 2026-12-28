import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Backends {
    public struct Static: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path.Backends {
    public var `static`: Ngrok.Path.Backends.Static { .init(contract: contract) }
}

extension Ngrok.Path.Backends.Static {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.StaticBackendList {
        try await self.contract.backends.`static`.list(NgrokContracts1.Backends.Static.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(address: String? = nil, description: String? = nil, metadata: String? = nil, tls: Ngrok.StaticBackendTLS? = nil) async throws(Ngrok.Failure) -> Ngrok.StaticBackend {
        try await self.contract.backends.`static`.create(NgrokContracts1.Backends.Static.Request.Create(address: address, description: description, metadata: metadata, tls: tls))
    }
}
