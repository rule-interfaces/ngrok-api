import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct Endpoints: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var endpoints: Ngrok.Path.Endpoints { .init(contract: contract) }
}

extension Ngrok.Path.Endpoints {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.EndpointList {
        try await self.contract.endpoints.list(NgrokContracts2.Endpoints.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(
        trafficPolicy: String,
        type: String,
        url: String,
        bindings: [String]? = nil,
        description: String? = nil,
        metadata: String? = nil,
        poolingEnabled: Bool? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.Endpoint {
        try await self.contract.endpoints.create(
            NgrokContracts2.Endpoints.Request.Create(
                trafficPolicy: trafficPolicy,
                type: type,
                url: url,
                bindings: bindings,
                description: description,
                metadata: metadata,
                poolingEnabled: poolingEnabled
            )
        )
    }
}
