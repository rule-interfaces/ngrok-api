import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Backends.Failover {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Backends.Failover {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Backends.Failover.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Backends.Failover.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.FailoverBackend { try await self.contract.backends.failover.get(id: self.id) }

    public func update(backends: [String]? = nil, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.FailoverBackend {
        try await self.contract.backends.failover.update(id: self.id, NgrokContracts1.Backends.Failover.Request.Update(backends: backends, description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.backends.failover.delete(id: self.id) }
}
