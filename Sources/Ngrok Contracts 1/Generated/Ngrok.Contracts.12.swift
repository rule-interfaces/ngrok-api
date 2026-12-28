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
    public struct Weighted: Weighted.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.Backends.Weighted.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.WeightedBackendList
            func create(_ request: NgrokContracts1.Backends.Weighted.Request.Create) async throws(Ngrok.Failure) -> Ngrok.WeightedBackend
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.WeightedBackend
            func update(id: String, _ request: NgrokContracts1.Backends.Weighted.Request.Update) async throws(Ngrok.Failure) -> Ngrok.WeightedBackend
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Backends.Weighted: HTTP.Interface {}

extension NgrokContracts1.Backends.Weighted.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backends/weighted"
        HTTP.Query.form(NgrokContracts1.Backends.Weighted.Request.ListQuery.self)
    }
}

extension NgrokContracts1.Backends.Weighted.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "backends/weighted"
        HTTP.Body.json(NgrokContracts1.Backends.Weighted.Request.Create.self)
    }
}

extension NgrokContracts1.Backends.Weighted.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backends/weighted"
        \.id
    }
}

extension NgrokContracts1.Backends.Weighted.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "backends/weighted"
        \.id
        HTTP.Body.json(NgrokContracts1.Backends.Weighted.Request.Update.self)
    }
}

extension NgrokContracts1.Backends.Weighted.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "backends/weighted"
        \.id
    }
}

extension NgrokContracts1.Backends.Weighted {
    public enum Request {}
}

extension NgrokContracts1.Backends.Weighted.Request {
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

extension NgrokContracts1.Backends.Weighted.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var backends: [String: Int64]?
        public var description: String?
        public var metadata: String?

        public init(backends: [String: Int64]? = nil, description: String? = nil, metadata: String? = nil) {
            self.backends = backends
            self.description = description
            self.metadata = metadata
        }
    }
}

extension NgrokContracts1.Backends.Weighted.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var backends: [String: Int64]?
        public var description: String?
        public var metadata: String?

        public init(backends: [String: Int64]? = nil, description: String? = nil, metadata: String? = nil) {
            self.backends = backends
            self.description = description
            self.metadata = metadata
        }
    }
}
