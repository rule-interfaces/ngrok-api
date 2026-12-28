import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Backends {
    public struct Failover: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path.Backends {
    public var failover: Ngrok.Path.Backends.Failover { .init(contract: contract) }
}

extension Ngrok.Path.Backends.Failover {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.FailoverBackendList {
        try await self.contract.backends.failover.list(NgrokContracts1.Backends.Failover.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(backends: [String]? = nil, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.FailoverBackend {
        try await self.contract.backends.failover.create(NgrokContracts1.Backends.Failover.Request.Create(backends: backends, description: description, metadata: metadata))
    }
}
