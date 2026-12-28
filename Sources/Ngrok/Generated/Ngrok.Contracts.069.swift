import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.EventDestinations {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.EventDestinations {
    public func callAsFunction(_ id: String) -> Ngrok.Path.EventDestinations.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.EventDestinations.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EventDestination { try await self.contract.eventDestinations.get(id: self.id) }

    public func update(description: String? = nil, format: String? = nil, metadata: String? = nil, target: Ngrok.EventTarget? = nil) async throws(Ngrok.Failure) -> Ngrok.EventDestination {
        try await self.contract.eventDestinations.update(id: self.id, NgrokContracts2.EventDestinations.Request.Update(description: description, format: format, metadata: metadata, target: target))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.eventDestinations.delete(id: self.id) }
}
