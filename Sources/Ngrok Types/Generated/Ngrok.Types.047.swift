public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPSEdgeRoute: Hashable, Sendable, JSON.Coded {
        public var backend: Ngrok.EndpointBackend?
        public var circuitBreaker: Ngrok.EndpointCircuitBreaker?
        public var compression: Ngrok.EndpointCompression?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var edgeId: String?
        public var id: String?
        public var ipRestriction: Ngrok.EndpointIPPolicy?
        public var match: String?
        public var matchType: String?
        public var metadata: String?
        public var oauth: Ngrok.EndpointOAuth?
        public var oidc: Ngrok.EndpointOIDC?
        public var requestHeaders: Ngrok.EndpointRequestHeaders?
        public var responseHeaders: Ngrok.EndpointResponseHeaders?
        public var saml: Ngrok.EndpointSAML?
        public var trafficPolicy: Ngrok.EndpointTrafficPolicy?
        public var uri: String?
        public var userAgentFilter: Ngrok.EndpointUserAgentFilter?
        public var webhookVerification: Ngrok.EndpointWebhookValidation?
        public var websocketTcpConverter: Ngrok.EndpointWebsocketTCPConverter?

        @inline(never)
        public init(
            backend: Ngrok.EndpointBackend? = nil,
            circuitBreaker: Ngrok.EndpointCircuitBreaker? = nil,
            compression: Ngrok.EndpointCompression? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            edgeId: String? = nil,
            id: String? = nil,
            ipRestriction: Ngrok.EndpointIPPolicy? = nil,
            match: String? = nil,
            matchType: String? = nil,
            metadata: String? = nil,
            oauth: Ngrok.EndpointOAuth? = nil,
            oidc: Ngrok.EndpointOIDC? = nil,
            requestHeaders: Ngrok.EndpointRequestHeaders? = nil,
            responseHeaders: Ngrok.EndpointResponseHeaders? = nil,
            saml: Ngrok.EndpointSAML? = nil,
            trafficPolicy: Ngrok.EndpointTrafficPolicy? = nil,
            uri: String? = nil,
            userAgentFilter: Ngrok.EndpointUserAgentFilter? = nil,
            webhookVerification: Ngrok.EndpointWebhookValidation? = nil,
            websocketTcpConverter: Ngrok.EndpointWebsocketTCPConverter? = nil
        ) {
            self.backend = backend
            self.circuitBreaker = circuitBreaker
            self.compression = compression
            self.createdAt = createdAt
            self.description = description
            self.edgeId = edgeId
            self.id = id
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
            self.uri = uri
            self.userAgentFilter = userAgentFilter
            self.webhookVerification = webhookVerification
            self.websocketTcpConverter = websocketTcpConverter
        }
    }
}
