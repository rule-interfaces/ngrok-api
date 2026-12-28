import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Tcp.Item {
    public struct IpRestriction: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Tcp.Item {
    public var ipRestriction: Ngrok.Path.Edges.Tcp.Item.IpRestriction { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Tcp.Item.IpRestriction {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointIPPolicy { try await self.contract.edges.tcp.ipRestriction.get(id: self.id) }

    public func replace(enabled: Bool? = nil, ipPolicyIds: [String]? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointIPPolicy {
        try await self.contract.edges.tcp.ipRestriction.replace(id: self.id, NgrokContracts1.Edges.Tcp.IpRestriction.Request.Replace(enabled: enabled, ipPolicyIds: ipPolicyIds))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.tcp.ipRestriction.delete(id: self.id) }
}
