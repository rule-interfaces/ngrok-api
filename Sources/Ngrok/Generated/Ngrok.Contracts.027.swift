import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path {
    public struct BotUsers: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var botUsers: Ngrok.Path.BotUsers { .init(contract: contract) }
}

extension Ngrok.Path.BotUsers {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.BotUserList {
        try await self.contract.botUsers.list(NgrokContracts1.BotUsers.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(active: Bool? = nil, name: String? = nil) async throws(Ngrok.Failure) -> Ngrok.BotUser {
        try await self.contract.botUsers.create(NgrokContracts1.BotUsers.Request.Create(active: active, name: name))
    }
}
