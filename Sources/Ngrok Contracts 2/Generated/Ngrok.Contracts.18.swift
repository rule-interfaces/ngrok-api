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
    public struct TunnelSessions: TunnelSessions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.TunnelSessions.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.TunnelSessionList
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.TunnelSession
            func restart(id: String, _ request: NgrokContracts2.TunnelSessions.Request.Restart) async throws(Ngrok.Failure)
            func stop(id: String, _ request: NgrokContracts2.TunnelSessions.Request.Stop) async throws(Ngrok.Failure)
            func update(id: String, _ request: NgrokContracts2.TunnelSessions.Request.Update) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.TunnelSessions: HTTP.Interface {}

extension NgrokContracts2.TunnelSessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tunnel_sessions"
        HTTP.Query.form(NgrokContracts2.TunnelSessions.Request.ListQuery.self)
    }
}

extension NgrokContracts2.TunnelSessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tunnel_sessions"
        \.id
    }
}

extension NgrokContracts2.TunnelSessions.Restart: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tunnel_sessions"
        \.id
        "restart"
        HTTP.Body.json(NgrokContracts2.TunnelSessions.Request.Restart.self)
    }
}

extension NgrokContracts2.TunnelSessions.Stop: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tunnel_sessions"
        \.id
        "stop"
        HTTP.Body.json(NgrokContracts2.TunnelSessions.Request.Stop.self)
    }
}

extension NgrokContracts2.TunnelSessions.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tunnel_sessions"
        \.id
        "update"
        HTTP.Body.json(NgrokContracts2.TunnelSessions.Request.Update.self)
    }
}

extension NgrokContracts2.TunnelSessions {
    public enum Request {}
}

extension NgrokContracts2.TunnelSessions.Request {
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

extension NgrokContracts2.TunnelSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restart: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension NgrokContracts2.TunnelSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension NgrokContracts2.TunnelSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}
