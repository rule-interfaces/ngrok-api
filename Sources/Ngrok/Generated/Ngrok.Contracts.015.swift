import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.App.Users {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.App.Users {
    public func callAsFunction(_ id: String) -> Ngrok.Path.App.Users.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.App.Users.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.ApplicationUser { try await self.contract.app.users.get(id: self.id) }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.app.users.delete(id: self.id) }
}
