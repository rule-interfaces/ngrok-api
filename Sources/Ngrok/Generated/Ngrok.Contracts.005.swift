public import Coder
public import IETF_RFC_3339
import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path {
    public struct AccessTokens: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var accessTokens: Ngrok.Path.AccessTokens { .init(contract: contract) }
}

extension Ngrok.Path.AccessTokens {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.PersonalAccessTokenList {
        try await self.contract.accessTokens.list(NgrokContracts1.AccessTokens.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(
        acl: [String]? = nil,
        description: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scopes: [String]? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.PersonalAccessToken {
        try await self.contract.accessTokens.create(NgrokContracts1.AccessTokens.Request.Create(acl: acl, description: description, expiresAt: expiresAt, scopes: scopes))
    }
}
