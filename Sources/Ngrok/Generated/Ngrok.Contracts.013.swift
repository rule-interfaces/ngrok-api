import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.App.Sessions {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.App.Sessions {
    public func callAsFunction(_ id: String) -> Ngrok.Path.App.Sessions.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.App.Sessions.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.ApplicationSession { try await self.contract.app.sessions.get(id: self.id) }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.app.sessions.delete(id: self.id) }
}
