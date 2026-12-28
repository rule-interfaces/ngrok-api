import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct IpRestrictions: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var ipRestrictions: Ngrok.Path.IpRestrictions { .init(contract: contract) }
}

extension Ngrok.Path.IpRestrictions {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.IPRestrictionList {
        try await self.contract.ipRestrictions.list(NgrokContracts2.IpRestrictions.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(ipPolicyIds: [String], type: String, description: String? = nil, enforced: Bool? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.IPRestriction {
        try await self.contract.ipRestrictions.create(
            NgrokContracts2.IpRestrictions.Request.Create(ipPolicyIds: ipPolicyIds, type: type, description: description, enforced: enforced, metadata: metadata)
        )
    }
}
