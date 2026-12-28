import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.AccessTokens {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.AccessTokens {
    public func callAsFunction(_ id: String) -> Ngrok.Path.AccessTokens.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.AccessTokens.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.PersonalAccessToken { try await self.contract.accessTokens.get(id: self.id) }

    public func update(description: String? = nil, scopes: [String]? = nil) async throws(Ngrok.Failure) -> Ngrok.PersonalAccessToken {
        try await self.contract.accessTokens.update(id: self.id, NgrokContracts1.AccessTokens.Request.Update(description: description, scopes: scopes))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.accessTokens.delete(id: self.id) }

    public func revoke() async throws(Ngrok.Failure) { try await self.contract.accessTokens.revoke(id: self.id, NgrokContracts1.AccessTokens.Request.Revoke()) }
}
