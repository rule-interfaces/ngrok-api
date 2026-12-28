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
    public struct SshUserCertificates: SshUserCertificates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.SshUserCertificates.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.SSHUserCertificateList
            func create(_ request: NgrokContracts2.SshUserCertificates.Request.Create) async throws(Ngrok.Failure) -> Ngrok.SSHUserCertificate
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.SSHUserCertificate
            func update(id: String, _ request: NgrokContracts2.SshUserCertificates.Request.Update) async throws(Ngrok.Failure) -> Ngrok.SSHUserCertificate
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.SshUserCertificates: HTTP.Interface {}

extension NgrokContracts2.SshUserCertificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ssh_user_certificates"
        HTTP.Query.form(NgrokContracts2.SshUserCertificates.Request.ListQuery.self)
    }
}

extension NgrokContracts2.SshUserCertificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ssh_user_certificates"
        HTTP.Body.json(NgrokContracts2.SshUserCertificates.Request.Create.self)
    }
}

extension NgrokContracts2.SshUserCertificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ssh_user_certificates"
        \.id
    }
}

extension NgrokContracts2.SshUserCertificates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ssh_user_certificates"
        \.id
        HTTP.Body.json(NgrokContracts2.SshUserCertificates.Request.Update.self)
    }
}

extension NgrokContracts2.SshUserCertificates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ssh_user_certificates"
        \.id
    }
}

extension NgrokContracts2.SshUserCertificates {
    public enum Request {}
}

extension NgrokContracts2.SshUserCertificates.Request {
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

extension NgrokContracts2.SshUserCertificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var publicKey: String
        public var sshCertificateAuthorityId: String
        public var criticalOptions: [String: String]?
        public var description: String?
        public var extensions: [String: String]?
        public var metadata: String?
        public var principals: [String]?
        public var validAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            publicKey: String,
            sshCertificateAuthorityId: String,
            criticalOptions: [String: String]? = nil,
            description: String? = nil,
            extensions: [String: String]? = nil,
            metadata: String? = nil,
            principals: [String]? = nil,
            validAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.publicKey = publicKey
            self.sshCertificateAuthorityId = sshCertificateAuthorityId
            self.criticalOptions = criticalOptions
            self.description = description
            self.extensions = extensions
            self.metadata = metadata
            self.principals = principals
            self.validAfter = validAfter
            self.validUntil = validUntil
        }
    }
}

extension NgrokContracts2.SshUserCertificates.Request {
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
