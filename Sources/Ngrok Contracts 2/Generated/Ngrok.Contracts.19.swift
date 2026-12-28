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

extension NgrokContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tunnels: Tunnels.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.Tunnels.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.TunnelList
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.Tunnel
        }
    }
}

extension NgrokContracts2.Tunnels: HTTP.Interface {}

extension NgrokContracts2.Tunnels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tunnels"
        HTTP.Query.form(NgrokContracts2.Tunnels.Request.ListQuery.self)
    }
}

extension NgrokContracts2.Tunnels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tunnels"
        \.id
    }
}

extension NgrokContracts2.Tunnels {
    public enum Request {}
}

extension NgrokContracts2.Tunnels.Request {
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
