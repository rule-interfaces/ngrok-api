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
    public struct BotUsers: BotUsers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.BotUsers.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.BotUserList
            func create(_ request: NgrokContracts1.BotUsers.Request.Create) async throws(Ngrok.Failure) -> Ngrok.BotUser
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.BotUser
            func update(id: String, _ request: NgrokContracts1.BotUsers.Request.Update) async throws(Ngrok.Failure) -> Ngrok.BotUser
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.BotUsers: HTTP.Interface {}

extension NgrokContracts1.BotUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bot_users"
        HTTP.Query.form(NgrokContracts1.BotUsers.Request.ListQuery.self)
    }
}

extension NgrokContracts1.BotUsers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bot_users"
        HTTP.Body.json(NgrokContracts1.BotUsers.Request.Create.self)
    }
}

extension NgrokContracts1.BotUsers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bot_users"
        \.id
    }
}

extension NgrokContracts1.BotUsers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bot_users"
        \.id
        HTTP.Body.json(NgrokContracts1.BotUsers.Request.Update.self)
    }
}

extension NgrokContracts1.BotUsers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bot_users"
        \.id
    }
}

extension NgrokContracts1.BotUsers {
    public enum Request {}
}

extension NgrokContracts1.BotUsers.Request {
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

extension NgrokContracts1.BotUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var name: String?

        public init(active: Bool? = nil, name: String? = nil) {
            self.active = active
            self.name = name
        }
    }
}

extension NgrokContracts1.BotUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var name: String?

        public init(active: Bool? = nil, name: String? = nil) {
            self.active = active
            self.name = name
        }
    }
}
