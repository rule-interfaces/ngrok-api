import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.IpRestrictions {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.IpRestrictions {
    public func callAsFunction(_ id: String) -> Ngrok.Path.IpRestrictions.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.IpRestrictions.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.IPRestriction { try await self.contract.ipRestrictions.get(id: self.id) }

    public func update(description: String? = nil, enforced: Bool? = nil, ipPolicyIds: [String]? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.IPRestriction {
        try await self.contract.ipRestrictions.update(
            id: self.id,
            NgrokContracts2.IpRestrictions.Request.Update(description: description, enforced: enforced, ipPolicyIds: ipPolicyIds, metadata: metadata)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.ipRestrictions.delete(id: self.id) }
}
