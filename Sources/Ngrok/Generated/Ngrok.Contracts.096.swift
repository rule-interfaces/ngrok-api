import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct TunnelSessions: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var tunnelSessions: Ngrok.Path.TunnelSessions { .init(contract: contract) }
}

extension Ngrok.Path.TunnelSessions {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.TunnelSessionList {
        try await self.contract.tunnelSessions.list(NgrokContracts2.TunnelSessions.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }
}
