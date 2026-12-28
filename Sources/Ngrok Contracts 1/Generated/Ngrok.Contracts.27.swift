public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts1.Edges.Https.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserAgentFilter: UserAgentFilter.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointUserAgentFilter
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointUserAgentFilter
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.UserAgentFilter: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "user_agent_filter"
    }
}

extension NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "user_agent_filter"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "user_agent_filter"
    }
}

extension NgrokContracts1.Edges.Https.Routes.UserAgentFilter {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allow: [String]?
        public var deny: [String]?
        public var enabled: Bool?

        public init(allow: [String]? = nil, deny: [String]? = nil, enabled: Bool? = nil) {
            self.allow = allow
            self.deny = deny
            self.enabled = enabled
        }
    }
}
