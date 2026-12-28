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
    public struct TunnelGroup: TunnelGroup.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.Backends.TunnelGroup.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.TunnelGroupBackendList
            func create(_ request: NgrokContracts1.Backends.TunnelGroup.Request.Create) async throws(Ngrok.Failure) -> Ngrok.TunnelGroupBackend
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.TunnelGroupBackend
            func update(id: String, _ request: NgrokContracts1.Backends.TunnelGroup.Request.Update) async throws(Ngrok.Failure) -> Ngrok.TunnelGroupBackend
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Backends.TunnelGroup: HTTP.Interface {}

extension NgrokContracts1.Backends.TunnelGroup.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backends/tunnel_group"
        HTTP.Query.form(NgrokContracts1.Backends.TunnelGroup.Request.ListQuery.self)
    }
}

extension NgrokContracts1.Backends.TunnelGroup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "backends/tunnel_group"
        HTTP.Body.json(NgrokContracts1.Backends.TunnelGroup.Request.Create.self)
    }
}

extension NgrokContracts1.Backends.TunnelGroup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backends/tunnel_group"
        \.id
    }
}

extension NgrokContracts1.Backends.TunnelGroup.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "backends/tunnel_group"
        \.id
        HTTP.Body.json(NgrokContracts1.Backends.TunnelGroup.Request.Update.self)
    }
}

extension NgrokContracts1.Backends.TunnelGroup.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "backends/tunnel_group"
        \.id
    }
}

extension NgrokContracts1.Backends.TunnelGroup {
    public enum Request {}
}

extension NgrokContracts1.Backends.TunnelGroup.Request {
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

extension NgrokContracts1.Backends.TunnelGroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var labels: [String: String]?
        public var metadata: String?

        public init(description: String? = nil, labels: [String: String]? = nil, metadata: String? = nil) {
            self.description = description
            self.labels = labels
            self.metadata = metadata
        }
    }
}

extension NgrokContracts1.Backends.TunnelGroup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var labels: [String: String]?
        public var metadata: String?

        public init(description: String? = nil, labels: [String: String]? = nil, metadata: String? = nil) {
            self.description = description
            self.labels = labels
            self.metadata = metadata
        }
    }
}
