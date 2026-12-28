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
    public struct Tls: Tls.Interface, Sendable {
        public protocol Interface {
            var backend: NgrokContracts1.Edges.Tls.Backend { get }
            var ipRestriction: NgrokContracts1.Edges.Tls.IpRestriction { get }
            var mutualTls: NgrokContracts1.Edges.Tls.MutualTls { get }
            var tlsTermination: NgrokContracts1.Edges.Tls.TlsTermination { get }
            var trafficPolicy: NgrokContracts1.Edges.Tls.TrafficPolicy { get }
            func list(_ query: NgrokContracts1.Edges.Tls.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.TLSEdgeList
            func create(_ request: NgrokContracts1.Edges.Tls.Request.Create) async throws(Ngrok.Failure) -> Ngrok.TLSEdge
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.TLSEdge
            func update(id: String, _ request: NgrokContracts1.Edges.Tls.Request.Update) async throws(Ngrok.Failure) -> Ngrok.TLSEdge
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Tls: HTTP.Interface {}

extension NgrokContracts1.Edges.Tls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/tls"
        HTTP.Query.form(NgrokContracts1.Edges.Tls.Request.ListQuery.self)
    }
}

extension NgrokContracts1.Edges.Tls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "edges/tls"
        HTTP.Body.json(NgrokContracts1.Edges.Tls.Request.Create.self)
    }
}

extension NgrokContracts1.Edges.Tls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/tls"
        \.id
    }
}

extension NgrokContracts1.Edges.Tls.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "edges/tls"
        \.id
        HTTP.Body.json(NgrokContracts1.Edges.Tls.Request.Update.self)
    }
}

extension NgrokContracts1.Edges.Tls.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/tls"
        \.id
    }
}

extension NgrokContracts1.Edges.Tls {
    public enum Request {}
}

extension NgrokContracts1.Edges.Tls.Request {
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

extension NgrokContracts1.Edges.Tls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var backend: Ngrok.EndpointBackendMutate?
        public var description: String?
        public var hostports: [String]?
        public var ipRestriction: Ngrok.EndpointIPPolicyMutate?
        public var metadata: String?
        public var mutualTls: Ngrok.EndpointMutualTLSMutate?
        public var tlsTermination: Ngrok.EndpointTLSTermination?
        public var trafficPolicy: Ngrok.EndpointTrafficPolicy?

        public init(
            backend: Ngrok.EndpointBackendMutate? = nil,
            description: String? = nil,
            hostports: [String]? = nil,
            ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
            metadata: String? = nil,
            mutualTls: Ngrok.EndpointMutualTLSMutate? = nil,
            tlsTermination: Ngrok.EndpointTLSTermination? = nil,
            trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil
        ) {
            self.backend = backend
            self.description = description
            self.hostports = hostports
            self.ipRestriction = ipRestriction
            self.metadata = metadata
            self.mutualTls = mutualTls
            self.tlsTermination = tlsTermination
            self.trafficPolicy = trafficPolicy
        }
    }
}

extension NgrokContracts1.Edges.Tls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var backend: Ngrok.EndpointBackendMutate?
        public var description: String?
        public var hostports: [String]?
        public var ipRestriction: Ngrok.EndpointIPPolicyMutate?
        public var metadata: String?
        public var mutualTls: Ngrok.EndpointMutualTLSMutate?
        public var tlsTermination: Ngrok.EndpointTLSTermination?
        public var trafficPolicy: Ngrok.EndpointTrafficPolicy?

        public init(
            backend: Ngrok.EndpointBackendMutate? = nil,
            description: String? = nil,
            hostports: [String]? = nil,
            ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
            metadata: String? = nil,
            mutualTls: Ngrok.EndpointMutualTLSMutate? = nil,
            tlsTermination: Ngrok.EndpointTLSTermination? = nil,
            trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil
        ) {
            self.backend = backend
            self.description = description
            self.hostports = hostports
            self.ipRestriction = ipRestriction
            self.metadata = metadata
            self.mutualTls = mutualTls
            self.tlsTermination = tlsTermination
            self.trafficPolicy = trafficPolicy
        }
    }
}
