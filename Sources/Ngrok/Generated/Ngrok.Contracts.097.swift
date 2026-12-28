import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.TunnelSessions {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.TunnelSessions {
    public func callAsFunction(_ id: String) -> Ngrok.Path.TunnelSessions.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.TunnelSessions.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.TunnelSession { try await self.contract.tunnelSessions.get(id: self.id) }

    public func restart() async throws(Ngrok.Failure) { try await self.contract.tunnelSessions.restart(id: self.id, NgrokContracts2.TunnelSessions.Request.Restart()) }

    public func stop() async throws(Ngrok.Failure) { try await self.contract.tunnelSessions.stop(id: self.id, NgrokContracts2.TunnelSessions.Request.Stop()) }

    public func update() async throws(Ngrok.Failure) { try await self.contract.tunnelSessions.update(id: self.id, NgrokContracts2.TunnelSessions.Request.Update()) }
}
