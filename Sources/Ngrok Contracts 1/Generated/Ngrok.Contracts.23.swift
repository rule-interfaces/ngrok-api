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
    public struct RequestHeaders: RequestHeaders.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointRequestHeaders
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.RequestHeaders.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointRequestHeaders
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.RequestHeaders: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.RequestHeaders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "request_headers"
    }
}

extension NgrokContracts1.Edges.Https.Routes.RequestHeaders.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "request_headers"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.RequestHeaders.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.RequestHeaders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "request_headers"
    }
}

extension NgrokContracts1.Edges.Https.Routes.RequestHeaders {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.RequestHeaders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var add: [String: String]?
        public var enabled: Bool?
        public var remove: [String]?

        public init(add: [String: String]? = nil, enabled: Bool? = nil, remove: [String]? = nil) {
            self.add = add
            self.enabled = enabled
            self.remove = remove
        }
    }
}
