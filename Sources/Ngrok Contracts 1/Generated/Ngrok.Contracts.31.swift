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
    public struct MutualTls: MutualTls.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointMutualTLS
            func replace(id: String, _ request: NgrokContracts1.Edges.Https.MutualTls.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointMutualTLS
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Https.MutualTls: HTTP.Interface {}

extension NgrokContracts1.Edges.Https.MutualTls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/https"
        \.id
        "mutual_tls"
    }
}

extension NgrokContracts1.Edges.Https.MutualTls.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/https"
        \.id
        "mutual_tls"
        HTTP.Body.json(NgrokContracts1.Edges.Https.MutualTls.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Https.MutualTls.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/https"
        \.id
        "mutual_tls"
    }
}

extension NgrokContracts1.Edges.Https.MutualTls {
    public enum Request {}
}

extension NgrokContracts1.Edges.Https.MutualTls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var certificateAuthorityIds: [String]?
        public var enabled: Bool?

        public init(certificateAuthorityIds: [String]? = nil, enabled: Bool? = nil) {
            self.certificateAuthorityIds = certificateAuthorityIds
            self.enabled = enabled
        }
    }
}
