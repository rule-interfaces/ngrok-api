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
    public struct Backend: Backend.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointBackend
            func replace(id: String, _ request: NgrokContracts1.Edges.Tls.Backend.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointBackend
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Tls.Backend: HTTP.Interface {}

extension NgrokContracts1.Edges.Tls.Backend.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/tls"
        \.id
        "backend"
    }
}

extension NgrokContracts1.Edges.Tls.Backend.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/tls"
        \.id
        "backend"
        HTTP.Body.json(NgrokContracts1.Edges.Tls.Backend.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Tls.Backend.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/tls"
        \.id
        "backend"
    }
}

extension NgrokContracts1.Edges.Tls.Backend {
    public enum Request {}
}

extension NgrokContracts1.Edges.Tls.Backend.Request {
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
