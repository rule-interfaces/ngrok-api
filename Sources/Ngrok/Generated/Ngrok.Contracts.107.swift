import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.EventSubscriptionsStep {
    public struct SourcesStep: Sendable {
        package let contract: NgrokContracts.API
        package let subscriptionId: String
        package let type: String
    }
}

extension Ngrok.Path.EventSubscriptionsStep {
    public func sources(_ type: String) -> Ngrok.Path.EventSubscriptionsStep.SourcesStep { .init(contract: contract, subscriptionId: subscriptionId, type: type) }
}

extension Ngrok.Path.EventSubscriptionsStep.SourcesStep {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EventSource { try await self.contract.eventSubscriptions.sources.get(subscriptionId: self.subscriptionId, type: self.type) }

    public func update() async throws(Ngrok.Failure) -> Ngrok.EventSource {
        try await self.contract.eventSubscriptions.sources.update(subscriptionId: self.subscriptionId, type: self.type, NgrokContracts2.EventSubscriptions.Sources.Request.Update())
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.eventSubscriptions.sources.delete(subscriptionId: self.subscriptionId, type: self.type) }
}
