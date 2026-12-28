import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Credentials {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Credentials {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Credentials.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Credentials.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.Credential { try await self.contract.credentials.get(id: self.id) }

    public func update(acl: [String]? = nil, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.Credential {
        try await self.contract.credentials.update(id: self.id, NgrokContracts1.Credentials.Request.Update(acl: acl, description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.credentials.delete(id: self.id) }
}
