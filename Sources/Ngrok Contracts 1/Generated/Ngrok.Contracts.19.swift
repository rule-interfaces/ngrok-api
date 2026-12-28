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
    public struct Compression: Compression.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointCompression
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.Compression.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointCompression
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.Compression: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.Compression.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "compression"
    }
}

extension NgrokContracts1.Edges.Https.Routes.Compression.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "compression"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.Compression.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.Compression.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "compression"
    }
}

extension NgrokContracts1.Edges.Https.Routes.Compression {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.Compression.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
