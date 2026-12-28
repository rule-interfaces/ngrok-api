import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.EventSubscriptionsStep {
    public struct Sources: Sendable {
        package let contract: NgrokContracts.API
        package let subscriptionId: String
    }
}

extension Ngrok.Path.EventSubscriptionsStep {
    public var sources: Ngrok.Path.EventSubscriptionsStep.Sources { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Ngrok.Path.EventSubscriptionsStep.Sources {
    public func list() async throws(Ngrok.Failure) -> Ngrok.EventSourceList { try await self.contract.eventSubscriptions.sources.list(subscriptionId: self.subscriptionId) }

    public func create(type: String? = nil) async throws(Ngrok.Failure) -> Ngrok.EventSource {
        try await self.contract.eventSubscriptions.sources.create(subscriptionId: self.subscriptionId, NgrokContracts2.EventSubscriptions.Sources.Request.Create(type: type))
    }
}
