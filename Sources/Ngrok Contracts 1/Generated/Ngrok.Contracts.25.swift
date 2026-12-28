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
    public struct Saml: Saml.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointSAML
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.Saml.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointSAML
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.Saml: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.Saml.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "saml"
    }
}

extension NgrokContracts1.Edges.Https.Routes.Saml.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "saml"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.Saml.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.Saml.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "saml"
    }
}

extension NgrokContracts1.Edges.Https.Routes.Saml {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.Saml.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowIdpInitiated: Bool?
        public var authorizedGroups: [String]?
        public var cookiePrefix: String?
        public var enabled: Bool?
        public var forceAuthn: Bool?
        public var idpMetadata: String?
        public var inactivityTimeout: Int64?
        public var maximumDuration: Int64?
        public var nameidFormat: String?
        public var optionsPassthrough: Bool?

        public init(
            allowIdpInitiated: Bool? = nil,
            authorizedGroups: [String]? = nil,
            cookiePrefix: String? = nil,
            enabled: Bool? = nil,
            forceAuthn: Bool? = nil,
            idpMetadata: String? = nil,
            inactivityTimeout: Int64? = nil,
            maximumDuration: Int64? = nil,
            nameidFormat: String? = nil,
            optionsPassthrough: Bool? = nil
        ) {
            self.allowIdpInitiated = allowIdpInitiated
            self.authorizedGroups = authorizedGroups
            self.cookiePrefix = cookiePrefix
            self.enabled = enabled
            self.forceAuthn = forceAuthn
            self.idpMetadata = idpMetadata
            self.inactivityTimeout = inactivityTimeout
            self.maximumDuration = maximumDuration
            self.nameidFormat = nameidFormat
            self.optionsPassthrough = optionsPassthrough
        }
    }
}
