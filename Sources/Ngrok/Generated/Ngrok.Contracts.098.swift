import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct Tunnels: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var tunnels: Ngrok.Path.Tunnels { .init(contract: contract) }
}

extension Ngrok.Path.Tunnels {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.TunnelList {
        try await self.contract.tunnels.list(NgrokContracts2.Tunnels.Request.ListQuery(beforeId: beforeId, limit: limit))
    }
}
