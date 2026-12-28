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
    public struct ReservedDomains: ReservedDomains.Interface, Sendable {
        public protocol Interface {
            var certificate: NgrokContracts2.ReservedDomains.Certificate { get }
            var certificateManagementPolicy: NgrokContracts2.ReservedDomains.CertificateManagementPolicy { get }
            func list(_ query: NgrokContracts2.ReservedDomains.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.ReservedDomainList
            func create(_ request: NgrokContracts2.ReservedDomains.Request.Create) async throws(Ngrok.Failure) -> Ngrok.ReservedDomain
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.ReservedDomain
            func update(id: String, _ request: NgrokContracts2.ReservedDomains.Request.Update) async throws(Ngrok.Failure) -> Ngrok.ReservedDomain
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.ReservedDomains: HTTP.Interface {}

extension NgrokContracts2.ReservedDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "reserved_domains"
        HTTP.Query.form(NgrokContracts2.ReservedDomains.Request.ListQuery.self)
    }
}

extension NgrokContracts2.ReservedDomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "reserved_domains"
        HTTP.Body.json(NgrokContracts2.ReservedDomains.Request.Create.self)
    }
}

extension NgrokContracts2.ReservedDomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "reserved_domains"
        \.id
    }
}

extension NgrokContracts2.ReservedDomains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "reserved_domains"
        \.id
        HTTP.Body.json(NgrokContracts2.ReservedDomains.Request.Update.self)
    }
}

extension NgrokContracts2.ReservedDomains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "reserved_domains"
        \.id
    }
}

extension NgrokContracts2.ReservedDomains {
    public enum Request {}
}

extension NgrokContracts2.ReservedDomains.Request {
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

extension NgrokContracts2.ReservedDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificateId: String?
        public var certificateManagementPolicy: Ngrok.ReservedDomainCertPolicy?
        public var description: String?
        public var domain: String?
        public var metadata: String?
        public var region: String?
        public var resolvesTo: [Ngrok.ReservedDomainResolvesToEntry]?

        public init(
            certificateId: String? = nil,
            certificateManagementPolicy: Ngrok.ReservedDomainCertPolicy? = nil,
            description: String? = nil,
            domain: String? = nil,
            metadata: String? = nil,
            region: String? = nil,
            resolvesTo: [Ngrok.ReservedDomainResolvesToEntry]? = nil
        ) {
            self.certificateId = certificateId
            self.certificateManagementPolicy = certificateManagementPolicy
            self.description = description
            self.domain = domain
            self.metadata = metadata
            self.region = region
            self.resolvesTo = resolvesTo
        }
    }
}

extension NgrokContracts2.ReservedDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var certificateId: String?
        public var certificateManagementPolicy: Ngrok.ReservedDomainCertPolicy?
        public var description: String?
        public var metadata: String?
        public var resolvesTo: [Ngrok.ReservedDomainResolvesToEntry]?

        public init(
            certificateId: String? = nil,
            certificateManagementPolicy: Ngrok.ReservedDomainCertPolicy? = nil,
            description: String? = nil,
            metadata: String? = nil,
            resolvesTo: [Ngrok.ReservedDomainResolvesToEntry]? = nil
        ) {
            self.certificateId = certificateId
            self.certificateManagementPolicy = certificateManagementPolicy
            self.description = description
            self.metadata = metadata
            self.resolvesTo = resolvesTo
        }
    }
}
