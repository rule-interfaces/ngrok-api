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
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.Credentials.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.CredentialList
            func create(_ request: NgrokContracts1.Credentials.Request.Create) async throws(Ngrok.Failure) -> Ngrok.Credential
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.Credential
            func update(id: String, _ request: NgrokContracts1.Credentials.Request.Update) async throws(Ngrok.Failure) -> Ngrok.Credential
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Credentials: HTTP.Interface {}

extension NgrokContracts1.Credentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "credentials"
        HTTP.Query.form(NgrokContracts1.Credentials.Request.ListQuery.self)
    }
}

extension NgrokContracts1.Credentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "credentials"
        HTTP.Body.json(NgrokContracts1.Credentials.Request.Create.self)
    }
}

extension NgrokContracts1.Credentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "credentials"
        \.id
    }
}

extension NgrokContracts1.Credentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "credentials"
        \.id
        HTTP.Body.json(NgrokContracts1.Credentials.Request.Update.self)
    }
}

extension NgrokContracts1.Credentials.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "credentials"
        \.id
    }
}

extension NgrokContracts1.Credentials {
    public enum Request {}
}

extension NgrokContracts1.Credentials.Request {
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

extension NgrokContracts1.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var acl: [String]?
        public var description: String?
        public var metadata: String?
        public var ownerId: String?

        public init(acl: [String]? = nil, description: String? = nil, metadata: String? = nil, ownerId: String? = nil) {
            self.acl = acl
            self.description = description
            self.metadata = metadata
            self.ownerId = ownerId
        }
    }
}

extension NgrokContracts1.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var acl: [String]?
        public var description: String?
        public var metadata: String?

        public init(acl: [String]? = nil, description: String? = nil, metadata: String? = nil) {
            self.acl = acl
            self.description = description
            self.metadata = metadata
        }
    }
}
