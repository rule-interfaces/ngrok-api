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
    public struct Static: Static.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.Backends.Static.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.StaticBackendList
            func create(_ request: NgrokContracts1.Backends.Static.Request.Create) async throws(Ngrok.Failure) -> Ngrok.StaticBackend
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.StaticBackend
            func update(id: String, _ request: NgrokContracts1.Backends.Static.Request.Update) async throws(Ngrok.Failure) -> Ngrok.StaticBackend
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Backends.Static: HTTP.Interface {}

extension NgrokContracts1.Backends.Static.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backends/static"
        HTTP.Query.form(NgrokContracts1.Backends.Static.Request.ListQuery.self)
    }
}

extension NgrokContracts1.Backends.Static.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "backends/static"
        HTTP.Body.json(NgrokContracts1.Backends.Static.Request.Create.self)
    }
}

extension NgrokContracts1.Backends.Static.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backends/static"
        \.id
    }
}

extension NgrokContracts1.Backends.Static.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "backends/static"
        \.id
        HTTP.Body.json(NgrokContracts1.Backends.Static.Request.Update.self)
    }
}

extension NgrokContracts1.Backends.Static.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "backends/static"
        \.id
    }
}

extension NgrokContracts1.Backends.Static {
    public enum Request {}
}

extension NgrokContracts1.Backends.Static.Request {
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

extension NgrokContracts1.Backends.Static.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var description: String?
        public var metadata: String?
        public var tls: Ngrok.StaticBackendTLS?

        public init(address: String? = nil, description: String? = nil, metadata: String? = nil, tls: Ngrok.StaticBackendTLS? = nil) {
            self.address = address
            self.description = description
            self.metadata = metadata
            self.tls = tls
        }
    }
}

extension NgrokContracts1.Backends.Static.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var description: String?
        public var metadata: String?
        public var tls: Ngrok.StaticBackendTLS?

        public init(address: String? = nil, description: String? = nil, metadata: String? = nil, tls: Ngrok.StaticBackendTLS? = nil) {
            self.address = address
            self.description = description
            self.metadata = metadata
            self.tls = tls
        }
    }
}
