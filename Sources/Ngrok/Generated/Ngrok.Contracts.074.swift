import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct IpPolicyRules: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var ipPolicyRules: Ngrok.Path.IpPolicyRules { .init(contract: contract) }
}

extension Ngrok.Path.IpPolicyRules {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.IPPolicyRuleList {
        try await self.contract.ipPolicyRules.list(NgrokContracts2.IpPolicyRules.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(action: String, cidr: String, ipPolicyId: String, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.IPPolicyRule {
        try await self.contract.ipPolicyRules.create(NgrokContracts2.IpPolicyRules.Request.Create(action: action, cidr: cidr, ipPolicyId: ipPolicyId, description: description, metadata: metadata))
    }
}
