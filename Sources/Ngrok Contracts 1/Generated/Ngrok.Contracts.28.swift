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
    public struct WebhookVerification: WebhookVerification.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointWebhookValidation
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.WebhookVerification.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointWebhookValidation
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.WebhookVerification: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.WebhookVerification.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "webhook_verification"
    }
}

extension NgrokContracts1.Edges.Https.Routes.WebhookVerification.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "webhook_verification"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.WebhookVerification.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.WebhookVerification.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "webhook_verification"
    }
}

extension NgrokContracts1.Edges.Https.Routes.WebhookVerification {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.WebhookVerification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var provider: String?
        public var secret: String?

        public init(enabled: Bool? = nil, provider: String? = nil, secret: String? = nil) {
            self.enabled = enabled
            self.provider = provider
            self.secret = secret
        }
    }
}
