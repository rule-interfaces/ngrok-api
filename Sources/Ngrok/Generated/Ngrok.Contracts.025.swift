import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Backends {
    public struct Weighted: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path.Backends {
    public var weighted: Ngrok.Path.Backends.Weighted { .init(contract: contract) }
}

extension Ngrok.Path.Backends.Weighted {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.WeightedBackendList {
        try await self.contract.backends.weighted.list(NgrokContracts1.Backends.Weighted.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(backends: [String: Int64]? = nil, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.WeightedBackend {
        try await self.contract.backends.weighted.create(NgrokContracts1.Backends.Weighted.Request.Create(backends: backends, description: description, metadata: metadata))
    }
}
