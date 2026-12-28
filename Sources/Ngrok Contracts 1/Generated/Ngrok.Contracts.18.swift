public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts1.Edges.Https.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CircuitBreaker: CircuitBreaker.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointCircuitBreaker
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointCircuitBreaker
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.CircuitBreaker: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "circuit_breaker"
    }
}

extension NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "circuit_breaker"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "circuit_breaker"
    }
}

extension NgrokContracts1.Edges.Https.Routes.CircuitBreaker {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var errorThresholdPercentage: Double?
        public var numBuckets: Int64?
        public var rollingWindow: Int64?
        public var trippedDuration: Int64?
        public var volumeThreshold: Int64?

        public init(
            enabled: Bool? = nil,
            errorThresholdPercentage: Double? = nil,
            numBuckets: Int64? = nil,
            rollingWindow: Int64? = nil,
            trippedDuration: Int64? = nil,
            volumeThreshold: Int64? = nil
        ) {
            self.enabled = enabled
            self.errorThresholdPercentage = errorThresholdPercentage
            self.numBuckets = numBuckets
            self.rollingWindow = rollingWindow
            self.trippedDuration = trippedDuration
            self.volumeThreshold = volumeThreshold
        }
    }
}
