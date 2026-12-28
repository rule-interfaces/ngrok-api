import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct IpPolicies: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var ipPolicies: Ngrok.Path.IpPolicies { .init(contract: contract) }
}

extension Ngrok.Path.IpPolicies {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.IPPolicyList {
        try await self.contract.ipPolicies.list(NgrokContracts2.IpPolicies.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.IPPolicy {
        try await self.contract.ipPolicies.create(NgrokContracts2.IpPolicies.Request.Create(description: description, metadata: metadata))
    }
}
