import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct EventSubscriptions: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var eventSubscriptions: Ngrok.Path.EventSubscriptions { .init(contract: contract) }
}

extension Ngrok.Path.EventSubscriptions {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.EventSubscriptionList {
        try await self.contract.eventSubscriptions.list(NgrokContracts2.EventSubscriptions.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(
        description: String? = nil,
        destinationIds: [String]? = nil,
        metadata: String? = nil,
        sources: [Ngrok.EventSourceReplace]? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.EventSubscription {
        try await self.contract.eventSubscriptions.create(
            NgrokContracts2.EventSubscriptions.Request.Create(description: description, destinationIds: destinationIds, metadata: metadata, sources: sources)
        )
    }
}
