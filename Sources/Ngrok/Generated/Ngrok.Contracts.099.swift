import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.Tunnels {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Tunnels {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Tunnels.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Tunnels.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.Tunnel { try await self.contract.tunnels.get(id: self.id) }
}
