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
    public struct AgentIngresses: AgentIngresses.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts1.AgentIngresses.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.AgentIngressList
            func create(_ request: NgrokContracts1.AgentIngresses.Request.Create) async throws(Ngrok.Failure) -> Ngrok.AgentIngress
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.AgentIngress
            func update(id: String, _ request: NgrokContracts1.AgentIngresses.Request.Update) async throws(Ngrok.Failure) -> Ngrok.AgentIngress
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts1.AgentIngresses: HTTP.Interface {}

extension NgrokContracts1.AgentIngresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent_ingresses"
        HTTP.Query.form(NgrokContracts1.AgentIngresses.Request.ListQuery.self)
    }
}

extension NgrokContracts1.AgentIngresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent_ingresses"
        HTTP.Body.json(NgrokContracts1.AgentIngresses.Request.Create.self)
    }
}

extension NgrokContracts1.AgentIngresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent_ingresses"
        \.id
    }
}

extension NgrokContracts1.AgentIngresses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "agent_ingresses"
        \.id
        HTTP.Body.json(NgrokContracts1.AgentIngresses.Request.Update.self)
    }
}

extension NgrokContracts1.AgentIngresses.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agent_ingresses"
        \.id
    }
}

extension NgrokContracts1.AgentIngresses {
    public enum Request {}
}

extension NgrokContracts1.AgentIngresses.Request {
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

extension NgrokContracts1.AgentIngresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var certificateManagementPolicy: Ngrok.AgentIngressCertPolicy?
        public var description: String?
        public var metadata: String?

        public init(domain: String, certificateManagementPolicy: Ngrok.AgentIngressCertPolicy? = nil, description: String? = nil, metadata: String? = nil) {
            self.domain = domain
            self.certificateManagementPolicy = certificateManagementPolicy
            self.description = description
            self.metadata = metadata
        }
    }
}

extension NgrokContracts1.AgentIngresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var certificateManagementPolicy: Ngrok.AgentIngressCertPolicy?
        public var description: String?
        public var metadata: String?

        public init(certificateManagementPolicy: Ngrok.AgentIngressCertPolicy? = nil, description: String? = nil, metadata: String? = nil) {
            self.certificateManagementPolicy = certificateManagementPolicy
            self.description = description
            self.metadata = metadata
        }
    }
}
