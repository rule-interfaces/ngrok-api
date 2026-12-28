import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.BotUsers {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.BotUsers {
    public func callAsFunction(_ id: String) -> Ngrok.Path.BotUsers.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.BotUsers.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.BotUser { try await self.contract.botUsers.get(id: self.id) }

    public func update(active: Bool? = nil, name: String? = nil) async throws(Ngrok.Failure) -> Ngrok.BotUser {
        try await self.contract.botUsers.update(id: self.id, NgrokContracts1.BotUsers.Request.Update(active: active, name: name))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.botUsers.delete(id: self.id) }
}
