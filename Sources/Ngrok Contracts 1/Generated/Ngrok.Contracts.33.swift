public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts1.Edges {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Https: Https.Interface, Sendable {
        public protocol Interface {
            var routes: NgrokContracts1.Edges.Https.Routes { get }
            var mutualTls: NgrokContracts1.Edges.Https.MutualTls { get }
            var tlsTermination: NgrokContracts1.Edges.Https.TlsTermination { get }
            func list(_ query: NgrokContracts1.Edges.Https.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdgeList
            func create(_ request: NgrokContracts1.Edges.Https.Request.Create) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdge
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdge
            func update(id: String, _ request: NgrokContracts1.Edges.Https.Request.Update) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdge
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        HTTP.Query.form(NgrokContracts1.Edges.Https.Request.ListQuery.self)
    }
}

extension NgrokContracts1.Edges.Https.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "edges/https"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Request.Create.self)
    }
}

extension NgrokContracts1.Edges.Https.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.id
    }
}

extension NgrokContracts1.Edges.Https.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "edges/https"
        \.id
        HTTP.Body.json(NgrokContracts1.Edges.Https.Request.Update.self)
    }
}

extension NgrokContracts1.Edges.Https.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.id
    }
}

extension NgrokContracts1.Edges.Https {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var beforeId: String?
        public var limit: String?

        public init(beforeId: String? = nil, limit: String? = nil) {
            self.beforeId = beforeId
            self.limit = limit
        }
    }
}

extension NgrokContracts1.Edges.Https.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var hostports: [String]?
        public var metadata: String?
        public var mutualTls: Ngrok.EndpointMutualTLSMutate?
        public var tlsTermination: Ngrok.EndpointTLSTerminationAtEdge?

        public init(
            description: String? = nil,
            hostports: [String]? = nil,
            metadata: String? = nil,
            mutualTls: Ngrok.EndpointMutualTLSMutate? = nil,
            tlsTermination: Ngrok.EndpointTLSTerminationAtEdge? = nil
        ) {
            self.description = description
            self.hostports = hostports
            self.metadata = metadata
            self.mutualTls = mutualTls
            self.tlsTermination = tlsTermination
        }
    }
}

extension NgrokContracts1.Edges.Https.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var hostports: [String]?
        public var metadata: String?
        public var mutualTls: Ngrok.EndpointMutualTLSMutate?
        public var tlsTermination: Ngrok.EndpointTLSTerminationAtEdge?

        public init(
            description: String? = nil,
            hostports: [String]? = nil,
            metadata: String? = nil,
            mutualTls: Ngrok.EndpointMutualTLSMutate? = nil,
            tlsTermination: Ngrok.EndpointTLSTerminationAtEdge? = nil
        ) {
            self.description = description
            self.hostports = hostports
            self.metadata = metadata
            self.mutualTls = mutualTls
            self.tlsTermination = tlsTermination
        }
    }
}
