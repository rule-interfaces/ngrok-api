import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.IpPolicyRules {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.IpPolicyRules {
    public func callAsFunction(_ id: String) -> Ngrok.Path.IpPolicyRules.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.IpPolicyRules.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.IPPolicyRule { try await self.contract.ipPolicyRules.get(id: self.id) }

    public func update(cidr: String? = nil, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.IPPolicyRule {
        try await self.contract.ipPolicyRules.update(id: self.id, NgrokContracts2.IpPolicyRules.Request.Update(cidr: cidr, description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.ipPolicyRules.delete(id: self.id) }
}
