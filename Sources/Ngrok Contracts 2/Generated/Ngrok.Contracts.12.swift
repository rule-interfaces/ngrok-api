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
    public struct ServiceUsers: ServiceUsers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.ServiceUsers.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.ServiceUserList
            func create(_ request: NgrokContracts2.ServiceUsers.Request.Create) async throws(Ngrok.Failure) -> Ngrok.ServiceUser
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.ServiceUser
            func update(id: String, _ request: NgrokContracts2.ServiceUsers.Request.Update) async throws(Ngrok.Failure) -> Ngrok.ServiceUser
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.ServiceUsers: HTTP.Interface {}

extension NgrokContracts2.ServiceUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "service_users"
        HTTP.Query.form(NgrokContracts2.ServiceUsers.Request.ListQuery.self)
    }
}

extension NgrokContracts2.ServiceUsers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "service_users"
        HTTP.Body.json(NgrokContracts2.ServiceUsers.Request.Create.self)
    }
}

extension NgrokContracts2.ServiceUsers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "service_users"
        \.id
    }
}

extension NgrokContracts2.ServiceUsers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "service_users"
        \.id
        HTTP.Body.json(NgrokContracts2.ServiceUsers.Request.Update.self)
    }
}

extension NgrokContracts2.ServiceUsers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "service_users"
        \.id
    }
}

extension NgrokContracts2.ServiceUsers {
    public enum Request {}
}

extension NgrokContracts2.ServiceUsers.Request {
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

extension NgrokContracts2.ServiceUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var name: String?
        public var roles: [String]?

        public init(active: Bool? = nil, name: String? = nil, roles: [String]? = nil) {
            self.active = active
            self.name = name
            self.roles = roles
        }
    }
}

extension NgrokContracts2.ServiceUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var name: String?
        public var roles: [String]?

        public init(active: Bool? = nil, name: String? = nil, roles: [String]? = nil) {
            self.active = active
            self.name = name
            self.roles = roles
        }
    }
}
