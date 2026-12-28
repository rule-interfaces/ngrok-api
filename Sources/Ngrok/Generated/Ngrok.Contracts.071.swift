import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.EventSubscriptions {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.EventSubscriptions {
    public func callAsFunction(_ id: String) -> Ngrok.Path.EventSubscriptions.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.EventSubscriptions.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EventSubscription { try await self.contract.eventSubscriptions.get(id: self.id) }

    public func update(
        description: String? = nil,
        destinationIds: [String]? = nil,
        metadata: String? = nil,
        sources: [Ngrok.EventSourceReplace]? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.EventSubscription {
        try await self.contract.eventSubscriptions.update(
            id: self.id,
            NgrokContracts2.EventSubscriptions.Request.Update(description: description, destinationIds: destinationIds, metadata: metadata, sources: sources)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.eventSubscriptions.delete(id: self.id) }
}
