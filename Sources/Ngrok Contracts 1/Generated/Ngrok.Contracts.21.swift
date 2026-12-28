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
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointOAuth
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.Oauth.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointOAuth
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.Oauth: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.Oauth.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "oauth"
    }
}

extension NgrokContracts1.Edges.Https.Routes.Oauth.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "oauth"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.Oauth.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.Oauth.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "oauth"
    }
}

extension NgrokContracts1.Edges.Https.Routes.Oauth {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.Oauth.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var authCheckInterval: Int64?
        public var cookiePrefix: String?
        public var enabled: Bool?
        public var inactivityTimeout: Int64?
        public var maximumDuration: Int64?
        public var optionsPassthrough: Bool?
        public var provider: Ngrok.EndpointOAuthProvider?

        @inline(never)
        public init(
            authCheckInterval: Int64? = nil,
            cookiePrefix: String? = nil,
            enabled: Bool? = nil,
            inactivityTimeout: Int64? = nil,
            maximumDuration: Int64? = nil,
            optionsPassthrough: Bool? = nil,
            provider: Ngrok.EndpointOAuthProvider? = nil
        ) {
            self.authCheckInterval = authCheckInterval
            self.cookiePrefix = cookiePrefix
            self.enabled = enabled
            self.inactivityTimeout = inactivityTimeout
            self.maximumDuration = maximumDuration
            self.optionsPassthrough = optionsPassthrough
            self.provider = provider
        }
    }
}
