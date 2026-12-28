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
    public struct Tcp: Tcp.Interface, Sendable {
        public protocol Interface {
            var backend: NgrokContracts1.Edges.Tcp.Backend { get }
            var ipRestriction: NgrokContracts1.Edges.Tcp.IpRestriction { get }
            var trafficPolicy: NgrokContracts1.Edges.Tcp.TrafficPolicy { get }
            func list(_ query: NgrokContracts1.Edges.Tcp.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.TCPEdgeList
            func create(_ request: NgrokContracts1.Edges.Tcp.Request.Create) async throws(Ngrok.Failure) -> Ngrok.TCPEdge
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.TCPEdge
            func update(id: String, _ request: NgrokContracts1.Edges.Tcp.Request.Update) async throws(Ngrok.Failure) -> Ngrok.TCPEdge
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Tcp: HTTP.Interface {}

extension NgrokContracts1.Edges.Tcp.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/tcp"
        HTTP.Query.form(NgrokContracts1.Edges.Tcp.Request.ListQuery.self)
    }
}

extension NgrokContracts1.Edges.Tcp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "edges/tcp"
        HTTP.Body.json(NgrokContracts1.Edges.Tcp.Request.Create.self)
    }
}

extension NgrokContracts1.Edges.Tcp.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/tcp"
        \.id
    }
}

extension NgrokContracts1.Edges.Tcp.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "edges/tcp"
        \.id
        HTTP.Body.json(NgrokContracts1.Edges.Tcp.Request.Update.self)
    }
}

extension NgrokContracts1.Edges.Tcp.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/tcp"
        \.id
    }
}

extension NgrokContracts1.Edges.Tcp {
    public enum Request {}
}

extension NgrokContracts1.Edges.Tcp.Request {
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

extension NgrokContracts1.Edges.Tcp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var backend: Ngrok.EndpointBackendMutate?
        public var description: String?
        public var hostports: [String]?
        public var ipRestriction: Ngrok.EndpointIPPolicyMutate?
        public var metadata: String?
        public var trafficPolicy: Ngrok.EndpointTrafficPolicy?

        public init(
            backend: Ngrok.EndpointBackendMutate? = nil,
            description: String? = nil,
            hostports: [String]? = nil,
            ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
            metadata: String? = nil,
            trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil
        ) {
            self.backend = backend
            self.description = description
            self.hostports = hostports
            self.ipRestriction = ipRestriction
            self.metadata = metadata
            self.trafficPolicy = trafficPolicy
        }
    }
}

extension NgrokContracts1.Edges.Tcp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var backend: Ngrok.EndpointBackendMutate?
        public var description: String?
        public var hostports: [String]?
        public var ipRestriction: Ngrok.EndpointIPPolicyMutate?
        public var metadata: String?
        public var trafficPolicy: Ngrok.EndpointTrafficPolicy?

        public init(
            backend: Ngrok.EndpointBackendMutate? = nil,
            description: String? = nil,
            hostports: [String]? = nil,
            ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
            metadata: String? = nil,
            trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil
        ) {
            self.backend = backend
            self.description = description
            self.hostports = hostports
            self.ipRestriction = ipRestriction
            self.metadata = metadata
            self.trafficPolicy = trafficPolicy
        }
    }
}
