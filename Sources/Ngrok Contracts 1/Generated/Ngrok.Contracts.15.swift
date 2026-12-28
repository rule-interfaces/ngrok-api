public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CertificateAuthorities: CertificateAuthorities.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.CertificateAuthorities.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.CertificateAuthorityList
            func create(_ request: NgrokContracts1.CertificateAuthorities.Request.Create) async throws(Ngrok.Failure) -> Ngrok.CertificateAuthority
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.CertificateAuthority
            func update(id: String, _ request: NgrokContracts1.CertificateAuthorities.Request.Update) async throws(Ngrok.Failure) -> Ngrok.CertificateAuthority
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.CertificateAuthorities: HTTP.Interface {}

extension NgrokContracts1.CertificateAuthorities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "certificate_authorities"
        HTTP.Query.form(NgrokContracts1.CertificateAuthorities.Request.ListQuery.self)
    }
}

extension NgrokContracts1.CertificateAuthorities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "certificate_authorities"
        HTTP.Body.json(NgrokContracts1.CertificateAuthorities.Request.Create.self)
    }
}

extension NgrokContracts1.CertificateAuthorities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "certificate_authorities"
        \.id
    }
}

extension NgrokContracts1.CertificateAuthorities.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "certificate_authorities"
        \.id
        HTTP.Body.json(NgrokContracts1.CertificateAuthorities.Request.Update.self)
    }
}

extension NgrokContracts1.CertificateAuthorities.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "certificate_authorities"
        \.id
    }
}

extension NgrokContracts1.CertificateAuthorities {
    public enum Request {}
}

extension NgrokContracts1.CertificateAuthorities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var beforeId: String?
        public var limit: String?
        public var filter: String?

        public init(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) {
            self.beforeId = beforeId
            self.limit = limit
            self.filter = filter
        }
    }
}

extension NgrokContracts1.CertificateAuthorities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var caPem: String
        public var description: String?
        public var metadata: String?

        public init(caPem: String, description: String? = nil, metadata: String? = nil) {
            self.caPem = caPem
            self.description = description
            self.metadata = metadata
        }
    }
}

extension NgrokContracts1.CertificateAuthorities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: String?

        public init(description: String? = nil, metadata: String? = nil) {
            self.description = description
            self.metadata = metadata
        }
    }
}
