import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public struct CircuitBreaker: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
        package let id: String
    }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item {
    public var circuitBreaker: Ngrok.Path.Edges.HttpsStep.Routes.Item.CircuitBreaker { .init(contract: contract, edgeId: edgeId, id: id) }
}

extension Ngrok.Path.Edges.HttpsStep.Routes.Item.CircuitBreaker {
    public func get() async throws(Ngrok.Failure) -> Ngrok.EndpointCircuitBreaker { try await self.contract.edges.https.routes.circuitBreaker.get(edgeId: self.edgeId, id: self.id) }

    public func replace(
        enabled: Bool? = nil,
        errorThresholdPercentage: Double? = nil,
        numBuckets: Int64? = nil,
        rollingWindow: Int64? = nil,
        trippedDuration: Int64? = nil,
        volumeThreshold: Int64? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.EndpointCircuitBreaker {
        try await self.contract.edges.https.routes.circuitBreaker.replace(
            edgeId: self.edgeId,
            id: self.id,
            NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Request.Replace(
                enabled: enabled,
                errorThresholdPercentage: errorThresholdPercentage,
                numBuckets: numBuckets,
                rollingWindow: rollingWindow,
                trippedDuration: trippedDuration,
                volumeThreshold: volumeThreshold
            )
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.edges.https.routes.circuitBreaker.delete(edgeId: self.edgeId, id: self.id) }
}
