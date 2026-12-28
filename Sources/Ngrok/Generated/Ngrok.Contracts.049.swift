import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Tls.Item {
    public struct TrafficPolicy: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Tls.Item {
    public var trafficPolicy: Ngrok.Path.Edges.Tls.Item.TrafficPolicy { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Tls.Item.TrafficPolicy {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointTrafficPolicy { try await self.contract.edges.tls.trafficPolicy.get(id: self.id) }

    public func replace(enabled: Bool? = nil, value: String? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointTrafficPolicy {
        try await self.contract.edges.tls.trafficPolicy.replace(id: self.id, NgrokContracts1.Edges.Tls.TrafficPolicy.Request.Replace(enabled: enabled, value: value))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.tls.trafficPolicy.delete(id: self.id) }
}
