public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts1.Edges.Https {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routes: Routes.Interface, Sendable {
        public protocol Interface {
            var backend: NgrokContracts1.Edges.Https.Routes.Backend { get }
            var circuitBreaker: NgrokContracts1.Edges.Https.Routes.CircuitBreaker { get }
            var compression: NgrokContracts1.Edges.Https.Routes.Compression { get }
            var ipRestriction: NgrokContracts1.Edges.Https.Routes.IpRestriction { get }
            var oauth: NgrokContracts1.Edges.Https.Routes.Oauth { get }
            var oidc: NgrokContracts1.Edges.Https.Routes.Oidc { get }
            var requestHeaders: NgrokContracts1.Edges.Https.Routes.RequestHeaders { get }
            var responseHeaders: NgrokContracts1.Edges.Https.Routes.ResponseHeaders { get }
            var saml: NgrokContracts1.Edges.Https.Routes.Saml { get }
            var trafficPolicy: NgrokContracts1.Edges.Https.Routes.TrafficPolicy { get }
            var userAgentFilter: NgrokContracts1.Edges.Https.Routes.UserAgentFilter { get }
            var webhookVerification: NgrokContracts1.Edges.Https.Routes.WebhookVerification { get }
            var websocketTcpConverter: NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter { get }
            func create(edgeId: String, _ request: NgrokContracts1.Edges.Https.Routes.Request.Create) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdgeRoute
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdgeRoute
            func update(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.Request.Update) async throws(Ngrok.Failure) -> Ngrok.HTTPSEdgeRoute
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "edges/https"
        \.edgeId
        "routes"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.Request.Create.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
    }
}

extension NgrokContracts1.Edges.Https.Routes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "edges/https"
        \.edgeId
        "routes"
        \.id
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.Request.Update.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
    }
}

extension NgrokContracts1.Edges.Https.Routes {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var match: String
        public var matchType: String
        public var backend: Ngrok.EndpointBackendMutate?
        public var circuitBreaker: Ngrok.EndpointCircuitBreaker?
        public var compression: Ngrok.EndpointCompression?
        public var description: String?
        public var ipRestriction: Ngrok.EndpointIPPolicyMutate?
        public var metadata: String?
        public var oauth: Ngrok.EndpointOAuth?
        public var oidc: Ngrok.EndpointOIDC?
        public var requestHeaders: Ngrok.EndpointRequestHeaders?
        public var responseHeaders: Ngrok.EndpointResponseHeaders?
        public var saml: Ngrok.EndpointSAMLMutate?
        public var trafficPolicy: Ngrok.EndpointTrafficPolicy?
        public var userAgentFilter: Ngrok.EndpointUserAgentFilter?
        public var webhookVerification: Ngrok.EndpointWebhookValidation?
        public var websocketTcpConverter: Ngrok.EndpointWebsocketTCPConverter?

        @inline(never)
        public init(
            match: String,
            matchType: String,
            backend: Ngrok.EndpointBackendMutate? = nil,
            circuitBreaker: Ngrok.EndpointCircuitBreaker? = nil,
            compression: Ngrok.EndpointCompression? = nil,
            description: String? = nil,
            ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
            metadata: String? = nil,
            oauth: Ngrok.EndpointOAuth? = nil,
            oidc: Ngrok.EndpointOIDC? = nil,
            requestHeaders: Ngrok.EndpointRequestHeaders? = nil,
            responseHeaders: Ngrok.EndpointResponseHeaders? = nil,
            saml: Ngrok.EndpointSAMLMutate? = nil,
            trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil,
            userAgentFilter: Ngrok.EndpointUserAgentFilter? = nil,
            webhookVerification: Ngrok.EndpointWebhookValidation? = nil,
            websocketTcpConverter: Ngrok.EndpointWebsocketTCPConverter? = nil
        ) {
            self.match = match
            self.matchType = matchType
            self.backend = backend
            self.circuitBreaker = circuitBreaker
            self.compression = compression
            self.description = description
            self.ipRestriction = ipRestriction
            self.metadata = metadata
            self.oauth = oauth
            self.oidc = oidc
            self.requestHeaders = requestHeaders
            self.responseHeaders = responseHeaders
            self.saml = saml
            self.trafficPolicy = trafficPolicy
            self.userAgentFilter = userAgentFilter
            self.webhookVerification = webhookVerification
            self.websocketTcpConverter = websocketTcpConverter
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var backend: Ngrok.EndpointBackendMutate?
        public var circuitBreaker: Ngrok.EndpointCircuitBreaker?
        public var compression: Ngrok.EndpointCompression?
        public var description: String?
        public var ipRestriction: Ngrok.EndpointIPPolicyMutate?
        public var match: String?
        public var matchType: String?
        public var metadata: String?
        public var oauth: Ngrok.EndpointOAuth?
        public var oidc: Ngrok.EndpointOIDC?
        public var requestHeaders: Ngrok.EndpointRequestHeaders?
        public var responseHeaders: Ngrok.EndpointResponseHeaders?
        public var saml: Ngrok.EndpointSAMLMutate?
        public var trafficPolicy: Ngrok.EndpointTrafficPolicy?
        public var userAgentFilter: Ngrok.EndpointUserAgentFilter?
        public var webhookVerification: Ngrok.EndpointWebhookValidation?
        public var websocketTcpConverter: Ngrok.EndpointWebsocketTCPConverter?

        @inline(never)
        public init(
            backend: Ngrok.EndpointBackendMutate? = nil,
            circuitBreaker: Ngrok.EndpointCircuitBreaker? = nil,
            compression: Ngrok.EndpointCompression? = nil,
            description: String? = nil,
            ipRestriction: Ngrok.EndpointIPPolicyMutate? = nil,
            match: String? = nil,
            matchType: String? = nil,
            metadata: String? = nil,
            oauth: Ngrok.EndpointOAuth? = nil,
            oidc: Ngrok.EndpointOIDC? = nil,
            requestHeaders: Ngrok.EndpointRequestHeaders? = nil,
            responseHeaders: Ngrok.EndpointResponseHeaders? = nil,
            saml: Ngrok.EndpointSAMLMutate? = nil,
            trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil,
            userAgentFilter: Ngrok.EndpointUserAgentFilter? = nil,
            webhookVerification: Ngrok.EndpointWebhookValidation? = nil,
            websocketTcpConverter: Ngrok.EndpointWebsocketTCPConverter? = nil
        ) {
            self.backend = backend
            self.circuitBreaker = circuitBreaker
            self.compression = compression
            self.description = description
            self.ipRestriction = ipRestriction
            self.match = match
            self.matchType = matchType
            self.metadata = metadata
            self.oauth = oauth
            self.oidc = oidc
            self.requestHeaders = requestHeaders
            self.responseHeaders = responseHeaders
            self.saml = saml
            self.trafficPolicy = trafficPolicy
            self.userAgentFilter = userAgentFilter
            self.webhookVerification = webhookVerification
            self.websocketTcpConverter = websocketTcpConverter
        }
    }
}
