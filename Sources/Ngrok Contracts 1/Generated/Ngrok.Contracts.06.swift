public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Ngrok_Types

extension NgrokContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.App.Users.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.ApplicationUserList
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.ApplicationUser
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.App.Users: HTTP.Interface {}

extension NgrokContracts1.App.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "app/users"
        HTTP.Query.form(NgrokContracts1.App.Users.Request.ListQuery.self)
    }
}

extension NgrokContracts1.App.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "app/users"
        \.id
    }
}

extension NgrokContracts1.App.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "app/users"
        \.id
    }
}

extension NgrokContracts1.App.Users {
    public enum Request {}
}

extension NgrokContracts1.App.Users.Request {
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
