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

extension NgrokContracts2.Vaults {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: NgrokContracts2.Vaults.Secrets.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.SecretList
        }
    }
}

extension NgrokContracts2.Vaults.Secrets: HTTP.Interface {}

extension NgrokContracts2.Vaults.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vaults"
        \.id
        "secrets"
        HTTP.Query.form(NgrokContracts2.Vaults.Secrets.Request.ListQuery.self)
    }
}

extension NgrokContracts2.Vaults.Secrets {
    public enum Request {}
}

extension NgrokContracts2.Vaults.Secrets.Request {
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
