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

extension NgrokContracts1.Backends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Failover: Failover.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.Backends.Failover.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.FailoverBackendList
            func create(_ request: NgrokContracts1.Backends.Failover.Request.Create) async throws(Ngrok.Failure) -> Ngrok.FailoverBackend
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.FailoverBackend
            func update(id: String, _ request: NgrokContracts1.Backends.Failover.Request.Update) async throws(Ngrok.Failure) -> Ngrok.FailoverBackend
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Backends.Failover: HTTP.Interface {}

extension NgrokContracts1.Backends.Failover.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backends/failover"
        HTTP.Query.form(NgrokContracts1.Backends.Failover.Request.ListQuery.self)
    }
}

extension NgrokContracts1.Backends.Failover.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "backends/failover"
        HTTP.Body.json(NgrokContracts1.Backends.Failover.Request.Create.self)
    }
}

extension NgrokContracts1.Backends.Failover.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backends/failover"
        \.id
    }
}

extension NgrokContracts1.Backends.Failover.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "backends/failover"
        \.id
        HTTP.Body.json(NgrokContracts1.Backends.Failover.Request.Update.self)
    }
}

extension NgrokContracts1.Backends.Failover.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "backends/failover"
        \.id
    }
}

extension NgrokContracts1.Backends.Failover {
    public enum Request {}
}

extension NgrokContracts1.Backends.Failover.Request {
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

extension NgrokContracts1.Backends.Failover.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var backends: [String]?
        public var description: String?
        public var metadata: String?

        public init(backends: [String]? = nil, description: String? = nil, metadata: String? = nil) {
            self.backends = backends
            self.description = description
            self.metadata = metadata
        }
    }
}

extension NgrokContracts1.Backends.Failover.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var backends: [String]?
        public var description: String?
        public var metadata: String?

        public init(backends: [String]? = nil, description: String? = nil, metadata: String? = nil) {
            self.backends = backends
            self.description = description
            self.metadata = metadata
        }
    }
}
