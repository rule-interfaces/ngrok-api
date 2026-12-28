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
    public struct VaultSecrets: VaultSecrets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.VaultSecrets.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.SecretList
            func create(_ request: NgrokContracts2.VaultSecrets.Request.Create) async throws(Ngrok.Failure) -> Ngrok.Secret
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.Secret
            func update(id: String, _ request: NgrokContracts2.VaultSecrets.Request.Update) async throws(Ngrok.Failure) -> Ngrok.Secret
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.VaultSecrets: HTTP.Interface {}

extension NgrokContracts2.VaultSecrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vault_secrets"
        HTTP.Query.form(NgrokContracts2.VaultSecrets.Request.ListQuery.self)
    }
}

extension NgrokContracts2.VaultSecrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vault_secrets"
        HTTP.Body.json(NgrokContracts2.VaultSecrets.Request.Create.self)
    }
}

extension NgrokContracts2.VaultSecrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vault_secrets"
        \.id
    }
}

extension NgrokContracts2.VaultSecrets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "vault_secrets"
        \.id
        HTTP.Body.json(NgrokContracts2.VaultSecrets.Request.Update.self)
    }
}

extension NgrokContracts2.VaultSecrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "vault_secrets"
        \.id
    }
}

extension NgrokContracts2.VaultSecrets {
    public enum Request {}
}

extension NgrokContracts2.VaultSecrets.Request {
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

extension NgrokContracts2.VaultSecrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: String?
        public var name: String?
        public var value: String?
        public var vaultId: String?
        public var vaultName: String?

        public init(description: String? = nil, metadata: String? = nil, name: String? = nil, value: String? = nil, vaultId: String? = nil, vaultName: String? = nil) {
            self.description = description
            self.metadata = metadata
            self.name = name
            self.value = value
            self.vaultId = vaultId
            self.vaultName = vaultName
        }
    }
}

extension NgrokContracts2.VaultSecrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: String?
        public var name: String?
        public var value: String?

        public init(description: String? = nil, metadata: String? = nil, name: String? = nil, value: String? = nil) {
            self.description = description
            self.metadata = metadata
            self.name = name
            self.value = value
        }
    }
}
