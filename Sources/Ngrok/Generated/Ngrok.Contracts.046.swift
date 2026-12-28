import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.Tls.Item {
    public struct IpRestriction: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Edges.Tls.Item {
    public var ipRestriction: Ngrok.Path.Edges.Tls.Item.IpRestriction { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Edges.Tls.Item.IpRestriction {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointIPPolicy { try await self.contract.edges.tls.ipRestriction.get(id: self.id) }

    public func replace(enabled: Bool? = nil, ipPolicyIds: [String]? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointIPPolicy {
        try await self.contract.edges.tls.ipRestriction.replace(id: self.id, NgrokContracts1.Edges.Tls.IpRestriction.Request.Replace(enabled: enabled, ipPolicyIds: ipPolicyIds))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.tls.ipRestriction.delete(id: self.id) }
}
