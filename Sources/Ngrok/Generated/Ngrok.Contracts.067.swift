import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.Endpoints {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Endpoints {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Endpoints.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Endpoints.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.Endpoint { try await self.contract.endpoints.get(id: self.id) }

    public func update(
        bindings: [String]? = nil,
        description: String? = nil,
        metadata: String? = nil,
        poolingEnabled: Bool? = nil,
        trafficPolicy: String? = nil,
        url: String? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.Endpoint {
        try await self.contract.endpoints.update(
            id: self.id,
            NgrokContracts2.Endpoints.Request.Update(bindings: bindings, description: description, metadata: metadata, poolingEnabled: poolingEnabled, trafficPolicy: trafficPolicy, url: url)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.endpoints.delete(id: self.id) }
}
