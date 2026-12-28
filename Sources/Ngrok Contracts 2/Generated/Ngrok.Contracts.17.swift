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

extension NgrokContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TlsCertificates: TlsCertificates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.TlsCertificates.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.TLSCertificateList
            func create(_ request: NgrokContracts2.TlsCertificates.Request.Create) async throws(Ngrok.Failure) -> Ngrok.TLSCertificate
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.TLSCertificate
            func update(id: String, _ request: NgrokContracts2.TlsCertificates.Request.Update) async throws(Ngrok.Failure) -> Ngrok.TLSCertificate
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.TlsCertificates: HTTP.Interface {}

extension NgrokContracts2.TlsCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tls_certificates"
        HTTP.Query.form(NgrokContracts2.TlsCertificates.Request.ListQuery.self)
    }
}

extension NgrokContracts2.TlsCertificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tls_certificates"
        HTTP.Body.json(NgrokContracts2.TlsCertificates.Request.Create.self)
    }
}

extension NgrokContracts2.TlsCertificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tls_certificates"
        \.id
    }
}

extension NgrokContracts2.TlsCertificates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "tls_certificates"
        \.id
        HTTP.Body.json(NgrokContracts2.TlsCertificates.Request.Update.self)
    }
}

extension NgrokContracts2.TlsCertificates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "tls_certificates"
        \.id
    }
}

extension NgrokContracts2.TlsCertificates {
    public enum Request {}
}

extension NgrokContracts2.TlsCertificates.Request {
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

extension NgrokContracts2.TlsCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificatePem: String
        public var privateKeyPem: String
        public var description: String?
        public var metadata: String?

        public init(certificatePem: String, privateKeyPem: String, description: String? = nil, metadata: String? = nil) {
            self.certificatePem = certificatePem
            self.privateKeyPem = privateKeyPem
            self.description = description
            self.metadata = metadata
        }
    }
}

extension NgrokContracts2.TlsCertificates.Request {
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
