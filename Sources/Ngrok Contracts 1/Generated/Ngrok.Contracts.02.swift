public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessTokens: AccessTokens.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.AccessTokens.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.PersonalAccessTokenList
            func create(_ request: NgrokContracts1.AccessTokens.Request.Create) async throws(Ngrok.Failure) -> Ngrok.PersonalAccessToken
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.PersonalAccessToken
            func update(id: String, _ request: NgrokContracts1.AccessTokens.Request.Update) async throws(Ngrok.Failure) -> Ngrok.PersonalAccessToken
            func delete(id: String) async throws(Ngrok.Failure)
            func revoke(id: String, _ request: NgrokContracts1.AccessTokens.Request.Revoke) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.AccessTokens: HTTP.Interface {}

extension NgrokContracts1.AccessTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "access_tokens"
        HTTP.Query.form(NgrokContracts1.AccessTokens.Request.ListQuery.self)
    }
}

extension NgrokContracts1.AccessTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "access_tokens"
        HTTP.Body.json(NgrokContracts1.AccessTokens.Request.Create.self)
    }
}

extension NgrokContracts1.AccessTokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "access_tokens"
        \.id
    }
}

extension NgrokContracts1.AccessTokens.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "access_tokens"
        \.id
        HTTP.Body.json(NgrokContracts1.AccessTokens.Request.Update.self)
    }
}

extension NgrokContracts1.AccessTokens.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "access_tokens"
        \.id
    }
}

extension NgrokContracts1.AccessTokens.Revoke: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "access_tokens"
        \.id
        "revoke"
        HTTP.Body.json(NgrokContracts1.AccessTokens.Request.Revoke.self)
    }
}

extension NgrokContracts1.AccessTokens {
    public enum Request {}
}

extension NgrokContracts1.AccessTokens.Request {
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

extension NgrokContracts1.AccessTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var acl: [String]?
        public var description: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?

        public init(acl: [String]? = nil, description: String? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, scopes: [String]? = nil) {
            self.acl = acl
            self.description = description
            self.expiresAt = expiresAt
            self.scopes = scopes
        }
    }
}

extension NgrokContracts1.AccessTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var scopes: [String]?

        public init(description: String? = nil, scopes: [String]? = nil) {
            self.description = description
            self.scopes = scopes
        }
    }
}

extension NgrokContracts1.AccessTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}
