import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path {
    public struct Credentials: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var credentials: Ngrok.Path.Credentials { .init(contract: contract) }
}

extension Ngrok.Path.Credentials {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.CredentialList {
        try await self.contract.credentials.list(NgrokContracts1.Credentials.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(acl: [String]? = nil, description: String? = nil, metadata: String? = nil, ownerId: String? = nil) async throws(Ngrok.Failure) -> Ngrok.Credential {
        try await self.contract.credentials.create(NgrokContracts1.Credentials.Request.Create(acl: acl, description: description, metadata: metadata, ownerId: ownerId))
    }
}
