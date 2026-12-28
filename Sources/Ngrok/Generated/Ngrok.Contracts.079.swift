import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.ReservedAddrs {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.ReservedAddrs {
    public func callAsFunction(_ id: String) -> Ngrok.Path.ReservedAddrs.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.ReservedAddrs.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.ReservedAddr { try await self.contract.reservedAddrs.get(id: self.id) }

    public func update(description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.ReservedAddr {
        try await self.contract.reservedAddrs.update(id: self.id, NgrokContracts2.ReservedAddrs.Request.Update(description: description, metadata: metadata))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.reservedAddrs.delete(id: self.id) }
}
