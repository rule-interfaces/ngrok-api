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
    public struct HttpResponse: HttpResponse.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.Backends.HttpResponse.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.HTTPResponseBackendList
            func create(_ request: NgrokContracts1.Backends.HttpResponse.Request.Create) async throws(Ngrok.Failure) -> Ngrok.HTTPResponseBackend
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.HTTPResponseBackend
            func update(id: String, _ request: NgrokContracts1.Backends.HttpResponse.Request.Update) async throws(Ngrok.Failure) -> Ngrok.HTTPResponseBackend
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Backends.HttpResponse: HTTP.Interface {}

extension NgrokContracts1.Backends.HttpResponse.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backends/http_response"
        HTTP.Query.form(NgrokContracts1.Backends.HttpResponse.Request.ListQuery.self)
    }
}

extension NgrokContracts1.Backends.HttpResponse.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "backends/http_response"
        HTTP.Body.json(NgrokContracts1.Backends.HttpResponse.Request.Create.self)
    }
}

extension NgrokContracts1.Backends.HttpResponse.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "backends/http_response"
        \.id
    }
}

extension NgrokContracts1.Backends.HttpResponse.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "backends/http_response"
        \.id
        HTTP.Body.json(NgrokContracts1.Backends.HttpResponse.Request.Update.self)
    }
}

extension NgrokContracts1.Backends.HttpResponse.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "backends/http_response"
        \.id
    }
}

extension NgrokContracts1.Backends.HttpResponse {
    public enum Request {}
}

extension NgrokContracts1.Backends.HttpResponse.Request {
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

extension NgrokContracts1.Backends.HttpResponse.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var description: String?
        public var headers: [String: String]?
        public var metadata: String?
        public var statusCode: Int64?

        public init(body: String? = nil, description: String? = nil, headers: [String: String]? = nil, metadata: String? = nil, statusCode: Int64? = nil) {
            self.body = body
            self.description = description
            self.headers = headers
            self.metadata = metadata
            self.statusCode = statusCode
        }
    }
}

extension NgrokContracts1.Backends.HttpResponse.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var description: String?
        public var headers: [String: String]?
        public var metadata: String?
        public var statusCode: Int64?

        public init(body: String? = nil, description: String? = nil, headers: [String: String]? = nil, metadata: String? = nil, statusCode: Int64? = nil) {
            self.body = body
            self.description = description
            self.headers = headers
            self.metadata = metadata
            self.statusCode = statusCode
        }
    }
}
