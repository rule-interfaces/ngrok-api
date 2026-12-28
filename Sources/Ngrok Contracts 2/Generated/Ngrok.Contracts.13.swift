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
    public struct SshCertificateAuthorities: SshCertificateAuthorities.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.SshCertificateAuthorities.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.SSHCertificateAuthorityList
            func create(_ request: NgrokContracts2.SshCertificateAuthorities.Request.Create) async throws(Ngrok.Failure) -> Ngrok.SSHCertificateAuthority
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.SSHCertificateAuthority
            func update(id: String, _ request: NgrokContracts2.SshCertificateAuthorities.Request.Update) async throws(Ngrok.Failure) -> Ngrok.SSHCertificateAuthority
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.SshCertificateAuthorities: HTTP.Interface {}

extension NgrokContracts2.SshCertificateAuthorities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ssh_certificate_authorities"
        HTTP.Query.form(NgrokContracts2.SshCertificateAuthorities.Request.ListQuery.self)
    }
}

extension NgrokContracts2.SshCertificateAuthorities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ssh_certificate_authorities"
        HTTP.Body.json(NgrokContracts2.SshCertificateAuthorities.Request.Create.self)
    }
}

extension NgrokContracts2.SshCertificateAuthorities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ssh_certificate_authorities"
        \.id
    }
}

extension NgrokContracts2.SshCertificateAuthorities.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ssh_certificate_authorities"
        \.id
        HTTP.Body.json(NgrokContracts2.SshCertificateAuthorities.Request.Update.self)
    }
}

extension NgrokContracts2.SshCertificateAuthorities.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ssh_certificate_authorities"
        \.id
    }
}

extension NgrokContracts2.SshCertificateAuthorities {
    public enum Request {}
}

extension NgrokContracts2.SshCertificateAuthorities.Request {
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

extension NgrokContracts2.SshCertificateAuthorities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var ellipticCurve: String?
        public var keySize: Int64?
        public var metadata: String?
        public var privateKeyType: String?

        public init(description: String? = nil, ellipticCurve: String? = nil, keySize: Int64? = nil, metadata: String? = nil, privateKeyType: String? = nil) {
            self.description = description
            self.ellipticCurve = ellipticCurve
            self.keySize = keySize
            self.metadata = metadata
            self.privateKeyType = privateKeyType
        }
    }
}

extension NgrokContracts2.SshCertificateAuthorities.Request {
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
