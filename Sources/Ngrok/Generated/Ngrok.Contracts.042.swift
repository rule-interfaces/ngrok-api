import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Tcp.Item {
    public struct TrafficPolicy: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Tcp.Item {
    public var trafficPolicy: Ngrok.Path.Edges.Tcp.Item.TrafficPolicy { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Tcp.Item.TrafficPolicy {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointTrafficPolicy { try await self.contract.edges.tcp.trafficPolicy.get(id: self.id) }

    public func replace(enabled: Bool? = nil, value: String? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointTrafficPolicy {
        try await self.contract.edges.tcp.trafficPolicy.replace(id: self.id, NgrokContracts1.Edges.Tcp.TrafficPolicy.Request.Replace(enabled: enabled, value: value))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.tcp.trafficPolicy.delete(id: self.id) }
}
