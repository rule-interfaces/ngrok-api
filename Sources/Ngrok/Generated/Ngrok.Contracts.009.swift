import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path {
    public struct ApiKeys: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var apiKeys: Ngrok.Path.ApiKeys { .init(contract: contract) }
}

extension Ngrok.Path.ApiKeys {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.APIKeyList {
        try await self.contract.apiKeys.list(NgrokContracts1.ApiKeys.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(description: String? = nil, metadata: String? = nil, ownerId: String? = nil) async throws(Ngrok.Failure) -> Ngrok.APIKey {
        try await self.contract.apiKeys.create(NgrokContracts1.ApiKeys.Request.Create(description: description, metadata: metadata, ownerId: ownerId))
    }
}
