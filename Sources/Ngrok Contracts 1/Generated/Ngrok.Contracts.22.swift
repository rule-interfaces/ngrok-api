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
    public struct Oidc: Oidc.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointOIDC
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.Oidc.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointOIDC
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.Oidc: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.Oidc.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "oidc"
    }
}

extension NgrokContracts1.Edges.Https.Routes.Oidc.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "oidc"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.Oidc.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.Oidc.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "oidc"
    }
}

extension NgrokContracts1.Edges.Https.Routes.Oidc {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.Oidc.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var cookiePrefix: String?
        public var enabled: Bool?
        public var inactivityTimeout: Int64?
        public var issuer: String?
        public var maximumDuration: Int64?
        public var optionsPassthrough: Bool?
        public var scopes: [String]?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            cookiePrefix: String? = nil,
            enabled: Bool? = nil,
            inactivityTimeout: Int64? = nil,
            issuer: String? = nil,
            maximumDuration: Int64? = nil,
            optionsPassthrough: Bool? = nil,
            scopes: [String]? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.cookiePrefix = cookiePrefix
            self.enabled = enabled
            self.inactivityTimeout = inactivityTimeout
            self.issuer = issuer
            self.maximumDuration = maximumDuration
            self.optionsPassthrough = optionsPassthrough
            self.scopes = scopes
        }
    }
}
