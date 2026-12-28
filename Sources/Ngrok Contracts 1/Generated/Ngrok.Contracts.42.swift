public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts1.Edges.Tls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrafficPolicy: TrafficPolicy.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointTrafficPolicy
            func replace(id: String, _ request: NgrokContracts1.Edges.Tls.TrafficPolicy.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointTrafficPolicy
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Tls.TrafficPolicy: HTTP.Interface {}

extension NgrokContracts1.Edges.Tls.TrafficPolicy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/tls"
        \.id
        "traffic_policy"
    }
}

extension NgrokContracts1.Edges.Tls.TrafficPolicy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/tls"
        \.id
        "traffic_policy"
        HTTP.Body.json(NgrokContracts1.Edges.Tls.TrafficPolicy.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Tls.TrafficPolicy.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/tls"
        \.id
        "traffic_policy"
    }
}

extension NgrokContracts1.Edges.Tls.TrafficPolicy {
    public enum Request {}
}

extension NgrokContracts1.Edges.Tls.TrafficPolicy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var value: String?

        public init(enabled: Bool? = nil, value: String? = nil) {
            self.enabled = enabled
            self.value = value
        }
    }
}
