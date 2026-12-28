public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts1.Edges.Tls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpRestriction: IpRestriction.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointIPPolicy
            func replace(id: String, _ request: NgrokContracts1.Edges.Tls.IpRestriction.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointIPPolicy
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Tls.IpRestriction: HTTP.Interface {}

extension NgrokContracts1.Edges.Tls.IpRestriction.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/tls"
        \.id
        "ip_restriction"
    }
}

extension NgrokContracts1.Edges.Tls.IpRestriction.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/tls"
        \.id
        "ip_restriction"
        HTTP.Body.json(NgrokContracts1.Edges.Tls.IpRestriction.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Tls.IpRestriction.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/tls"
        \.id
        "ip_restriction"
    }
}

extension NgrokContracts1.Edges.Tls.IpRestriction {
    public enum Request {}
}

extension NgrokContracts1.Edges.Tls.IpRestriction.Request {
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
