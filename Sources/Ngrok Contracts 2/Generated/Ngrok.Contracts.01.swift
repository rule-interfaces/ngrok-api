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

extension NgrokContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoints: Endpoints.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.Endpoints.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.EndpointList
            func create(_ request: NgrokContracts2.Endpoints.Request.Create) async throws(Ngrok.Failure) -> Ngrok.Endpoint
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.Endpoint
            func update(id: String, _ request: NgrokContracts2.Endpoints.Request.Update) async throws(Ngrok.Failure) -> Ngrok.Endpoint
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.Endpoints: HTTP.Interface {}

extension NgrokContracts2.Endpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "endpoints"
        HTTP.Query.form(NgrokContracts2.Endpoints.Request.ListQuery.self)
    }
}

extension NgrokContracts2.Endpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "endpoints"
        HTTP.Body.json(NgrokContracts2.Endpoints.Request.Create.self)
    }
}

extension NgrokContracts2.Endpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "endpoints"
        \.id
    }
}

extension NgrokContracts2.Endpoints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "endpoints"
        \.id
        HTTP.Body.json(NgrokContracts2.Endpoints.Request.Update.self)
    }
}

extension NgrokContracts2.Endpoints.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "endpoints"
        \.id
    }
}

extension NgrokContracts2.Endpoints {
    public enum Request {}
}

extension NgrokContracts2.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var beforeId: String?
        public var limit: String?
        public var filter: String?

        public init(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) {
            self.beforeId = beforeId
            self.limit = limit
            self.filter = filter
        }
    }
}

extension NgrokContracts2.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var trafficPolicy: String
        public var type: String
        public var url: String
        public var bindings: [String]?
        public var description: String?
        public var metadata: String?
        public var poolingEnabled: Bool?

        public init(trafficPolicy: String, type: String, url: String, bindings: [String]? = nil, description: String? = nil, metadata: String? = nil, poolingEnabled: Bool? = nil) {
            self.trafficPolicy = trafficPolicy
            self.type = type
            self.url = url
            self.bindings = bindings
            self.description = description
            self.metadata = metadata
            self.poolingEnabled = poolingEnabled
        }
    }
}

extension NgrokContracts2.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bindings: [String]?
        public var description: String?
        public var metadata: String?
        public var poolingEnabled: Bool?
        public var trafficPolicy: String?
        public var url: String?

        public init(bindings: [String]? = nil, description: String? = nil, metadata: String? = nil, poolingEnabled: Bool? = nil, trafficPolicy: String? = nil, url: String? = nil) {
            self.bindings = bindings
            self.description = description
            self.metadata = metadata
            self.poolingEnabled = poolingEnabled
            self.trafficPolicy = trafficPolicy
            self.url = url
        }
    }
}
