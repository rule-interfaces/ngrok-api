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
    public struct TlsTermination: TlsTermination.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.EndpointTLSTermination
            func replace(id: String, _ request: NgrokContracts1.Edges.Tls.TlsTermination.Request.Replace) async throws(Ngrok.Failure) -> Ngrok.EndpointTLSTermination
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.Edges.Tls.TlsTermination: HTTP.Interface {}

extension NgrokContracts1.Edges.Tls.TlsTermination.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "edges/tls"
        \.id
        "tls_termination"
    }
}

extension NgrokContracts1.Edges.Tls.TlsTermination.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "edges/tls"
        \.id
        "tls_termination"
        HTTP.Body.json(NgrokContracts1.Edges.Tls.TlsTermination.Request.Replace.self)
    }
}

extension NgrokContracts1.Edges.Tls.TlsTermination.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "edges/tls"
        \.id
        "tls_termination"
    }
}

extension NgrokContracts1.Edges.Tls.TlsTermination {
    public enum Request {}
}

extension NgrokContracts1.Edges.Tls.TlsTermination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var minVersion: String?
        public var terminateAt: String?

        public init(enabled: Bool? = nil, minVersion: String? = nil, terminateAt: String? = nil) {
            self.enabled = enabled
            self.minVersion = minVersion
            self.terminateAt = terminateAt
        }
    }
}
