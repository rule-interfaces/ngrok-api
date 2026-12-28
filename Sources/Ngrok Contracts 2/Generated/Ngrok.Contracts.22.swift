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
    public struct Vaults: Vaults.Interface, Sendable {
        public protocol Interface {
            var secrets: NgrokContracts2.Vaults.Secrets { get }
            func list(_ query: NgrokContracts2.Vaults.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.VaultList
            func create(_ request: NgrokContracts2.Vaults.Request.Create) async throws(Ngrok.Failure) -> Ngrok.Vault
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.Vault
            func update(id: String, _ request: NgrokContracts2.Vaults.Request.Update) async throws(Ngrok.Failure) -> Ngrok.Vault
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.Vaults: HTTP.Interface {}

extension NgrokContracts2.Vaults.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vaults"
        HTTP.Query.form(NgrokContracts2.Vaults.Request.ListQuery.self)
    }
}

extension NgrokContracts2.Vaults.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vaults"
        HTTP.Body.json(NgrokContracts2.Vaults.Request.Create.self)
    }
}

extension NgrokContracts2.Vaults.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vaults"
        \.id
    }
}

extension NgrokContracts2.Vaults.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "vaults"
        \.id
        HTTP.Body.json(NgrokContracts2.Vaults.Request.Update.self)
    }
}

extension NgrokContracts2.Vaults.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "vaults"
        \.id
    }
}

extension NgrokContracts2.Vaults {
    public enum Request {}
}

extension NgrokContracts2.Vaults.Request {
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

extension NgrokContracts2.Vaults.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: String?
        public var name: String?

        public init(description: String? = nil, metadata: String? = nil, name: String? = nil) {
            self.description = description
            self.metadata = metadata
            self.name = name
        }
    }
}

extension NgrokContracts2.Vaults.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: String?
        public var name: String?

        public init(description: String? = nil, metadata: String? = nil, name: String? = nil) {
            self.description = description
            self.metadata = metadata
            self.name = name
        }
    }
}
