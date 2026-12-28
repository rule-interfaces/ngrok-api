import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.App {
    public struct Sessions: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path.App {
    public var sessions: Ngrok.Path.App.Sessions { .init(contract: contract) }
}

extension Ngrok.Path.App.Sessions {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.ApplicationSessionList {
        try await self.contract.app.sessions.list(NgrokContracts1.App.Sessions.Request.ListQuery(beforeId: beforeId, limit: limit))
    }
}
