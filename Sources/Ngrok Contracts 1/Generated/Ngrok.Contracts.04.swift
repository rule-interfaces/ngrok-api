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

extension NgrokContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.ApiKeys.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.APIKeyList
            func create(_ request: NgrokContracts1.ApiKeys.Request.Create) async throws(Ngrok.Failure) -> Ngrok.APIKey
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.APIKey
            func update(id: String, _ request: NgrokContracts1.ApiKeys.Request.Update) async throws(Ngrok.Failure) -> Ngrok.APIKey
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.ApiKeys: HTTP.Interface {}

extension NgrokContracts1.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api_keys"
        HTTP.Query.form(NgrokContracts1.ApiKeys.Request.ListQuery.self)
    }
}

extension NgrokContracts1.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api_keys"
        HTTP.Body.json(NgrokContracts1.ApiKeys.Request.Create.self)
    }
}

extension NgrokContracts1.ApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api_keys"
        \.id
    }
}

extension NgrokContracts1.ApiKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api_keys"
        \.id
        HTTP.Body.json(NgrokContracts1.ApiKeys.Request.Update.self)
    }
}

extension NgrokContracts1.ApiKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api_keys"
        \.id
    }
}

extension NgrokContracts1.ApiKeys {
    public enum Request {}
}

extension NgrokContracts1.ApiKeys.Request {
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

extension NgrokContracts1.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: String?
        public var ownerId: String?

        public init(description: String? = nil, metadata: String? = nil, ownerId: String? = nil) {
            self.description = description
            self.metadata = metadata
            self.ownerId = ownerId
        }
    }
}

extension NgrokContracts1.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: String?

        public init(description: String? = nil, metadata: String? = nil) {
            self.description = description
            self.metadata = metadata
        }
    }
}
