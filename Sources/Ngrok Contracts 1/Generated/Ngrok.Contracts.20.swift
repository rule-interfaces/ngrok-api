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
    public struct IpRestriction: IpRestriction.Interface, Sendable {
        public protocol Interface {
            func get(edgeId: String, id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointIPPolicy
            func replace(edgeId: String, id: String, _ request: NgrokContracts1.Edges.Https.Routes.IpRestriction.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointIPPolicy
            func delete(edgeId: String, id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.Routes.IpRestriction: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.Routes.IpRestriction.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "ip_restriction"
    }
}

extension NgrokContracts1.Edges.Https.Routes.IpRestriction.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "ip_restriction"
        HTTP.Body.json(NgrokContracts1.Edges.Https.Routes.IpRestriction.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.Routes.IpRestriction.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.edgeId
        "routes"
        \.id
        "ip_restriction"
    }
}

extension NgrokContracts1.Edges.Https.Routes.IpRestriction {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.Routes.IpRestriction.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var ipPolicyIds: [String]?

        public init(enabled: Bool? = nil, ipPolicyIds: [String]? = nil) {
            self.enabled = enabled
            self.ipPolicyIds = ipPolicyIds
        }
    }
}
