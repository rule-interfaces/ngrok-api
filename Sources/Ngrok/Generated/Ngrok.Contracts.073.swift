import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.IpPolicies {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.IpPolicies {
    public func callAsFunction(_ id: String) -> Ngrok.Path.IpPolicies.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.IpPolicies.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.IPPolicy { try await self.contract.ipPolicies.get(id: self.id) }

    public func update(description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.IPPolicy {
        try await self.contract.ipPolicies.update(id: self.id, NgrokContracts2.IpPolicies.Request.Update(description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.ipPolicies.delete(id: self.id) }
}
