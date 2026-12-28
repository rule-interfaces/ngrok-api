public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SshHostCertificates: SshHostCertificates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.SshHostCertificates.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.SSHHostCertificateList
            func create(_ request: NgrokContracts2.SshHostCertificates.Request.Create) async throws(Ngrok.Failure) -> Ngrok.SSHHostCertificate
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.SSHHostCertificate
            func update(id: String, _ request: NgrokContracts2.SshHostCertificates.Request.Update) async throws(Ngrok.Failure) -> Ngrok.SSHHostCertificate
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.SshHostCertificates: HTTP.Interface {}

extension NgrokContracts2.SshHostCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ssh_host_certificates"
        HTTP.Query.form(NgrokContracts2.SshHostCertificates.Request.ListQuery.self)
    }
}

extension NgrokContracts2.SshHostCertificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ssh_host_certificates"
        HTTP.Body.json(NgrokContracts2.SshHostCertificates.Request.Create.self)
    }
}

extension NgrokContracts2.SshHostCertificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ssh_host_certificates"
        \.id
    }
}

extension NgrokContracts2.SshHostCertificates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ssh_host_certificates"
        \.id
        HTTP.Body.json(NgrokContracts2.SshHostCertificates.Request.Update.self)
    }
}

extension NgrokContracts2.SshHostCertificates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ssh_host_certificates"
        \.id
    }
}

extension NgrokContracts2.SshHostCertificates {
    public enum Request {}
}

extension NgrokContracts2.SshHostCertificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var beforeId: String?
        public var limit: String?

        public init(beforeId: String? = nil, limit: String? = nil) {
            self.beforeId = beforeId
            self.limit = limit
        }
    }
}

extension NgrokContracts2.SshHostCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var publicKey: String
        public var sshCertificateAuthorityId: String
        public var description: String?
        public var metadata: String?
        public var principals: [String]?
        public var validAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            publicKey: String,
            sshCertificateAuthorityId: String,
            description: String? = nil,
            metadata: String? = nil,
            principals: [String]? = nil,
            validAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.publicKey = publicKey
            self.sshCertificateAuthorityId = sshCertificateAuthorityId
            self.description = description
            self.metadata = metadata
            self.principals = principals
            self.validAfter = validAfter
            self.validUntil = validUntil
        }
    }
}

extension NgrokContracts2.SshHostCertificates.Request {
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
