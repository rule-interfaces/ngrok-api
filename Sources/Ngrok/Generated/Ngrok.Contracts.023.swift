import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Backends {
    public struct TunnelGroup: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path.Backends {
    public var tunnelGroup: Ngrok.Path.Backends.TunnelGroup { .init(contract: contract) }
}

extension Ngrok.Path.Backends.TunnelGroup {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.TunnelGroupBackendList {
        try await self.contract.backends.tunnelGroup.list(NgrokContracts1.Backends.TunnelGroup.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(description: String? = nil, labels: [String: String]? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.TunnelGroupBackend {
        try await self.contract.backends.tunnelGroup.create(NgrokContracts1.Backends.TunnelGroup.Request.Create(description: description, labels: labels, metadata: metadata))
    }
}
