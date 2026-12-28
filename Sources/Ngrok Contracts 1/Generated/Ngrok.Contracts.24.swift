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
    public struct ResponseHeaders: ResponseHeaders.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointResponseHeaders
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointResponseHeaders
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.ResponseHeaders: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "response_headers"
    }
}

extension NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "response_headers"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "response_headers"
    }
}

extension NgrokContracts1.Edges.Https.Routes.ResponseHeaders {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Request {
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
