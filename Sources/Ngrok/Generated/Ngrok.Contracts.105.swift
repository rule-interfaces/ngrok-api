public import Ngrok_Types

extension Ngrok.Path {
    public struct EventSubscriptionsStep: Sendable {
        package let contract: NgrokContracts.API
        package let subscriptionId: String
    }
}

extension Ngrok.Path {
    public func eventSubscriptions(_ subscriptionId: String) -> Ngrok.Path.EventSubscriptionsStep { .init(contract: contract, subscriptionId: subscriptionId) }
}
