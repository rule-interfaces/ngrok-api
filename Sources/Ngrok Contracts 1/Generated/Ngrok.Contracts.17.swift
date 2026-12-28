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
    public struct Backend: Backend.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointBackend
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.Backend.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointBackend
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.Backend: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.Backend.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "backend"
    }
}

extension NgrokContracts1.Edges.Https.Routes.Backend.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "backend"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.Backend.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.Backend.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "backend"
    }
}

extension NgrokContracts1.Edges.Https.Routes.Backend {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.Backend.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var backendId: String?
        public var enabled: Bool?

        public init(backendId: String? = nil, enabled: Bool? = nil) {
            self.backendId = backendId
            self.enabled = enabled
        }
    }
}
