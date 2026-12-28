import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.App {
    public struct Users: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path.App {
    public var users: Ngrok.Path.App.Users { .init(contract: contract) }
}

extension Ngrok.Path.App.Users {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.ApplicationUserList {
        try await self.contract.app.users.list(NgrokContracts1.App.Users.Request.ListQuery(beforeId: beforeId, limit: limit))
    }
}
