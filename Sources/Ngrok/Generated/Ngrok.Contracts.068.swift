import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct EventDestinations: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var eventDestinations: Ngrok.Path.EventDestinations { .init(contract: contract) }
}

extension Ngrok.Path.EventDestinations {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.EventDestinationList {
        try await self.contract.eventDestinations.list(NgrokContracts2.EventDestinations.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(description: String? = nil, format: String? = nil, metadata: String? = nil, target: Ngrok.EventTarget? = nil) async throws(Ngrok.Failure) -> Ngrok.EventDestination {
        try await self.contract.eventDestinations.create(NgrokContracts2.EventDestinations.Request.Create(description: description, format: format, metadata: metadata, target: target))
    }
}
