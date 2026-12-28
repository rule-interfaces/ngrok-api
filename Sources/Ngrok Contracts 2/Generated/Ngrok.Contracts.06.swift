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
    public struct IpPolicyRules: IpPolicyRules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.IpPolicyRules.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.IPPolicyRuleList
            func create(_ request: NgrokContracts2.IpPolicyRules.Request.Create) async throws(Ngrok.Failure) -> Ngrok.IPPolicyRule
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.IPPolicyRule
            func update(id: String, _ request: NgrokContracts2.IpPolicyRules.Request.Update) async throws(Ngrok.Failure) -> Ngrok.IPPolicyRule
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.IpPolicyRules: HTTP.Interface {}

extension NgrokContracts2.IpPolicyRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ip_policy_rules"
        HTTP.Query.form(NgrokContracts2.IpPolicyRules.Request.ListQuery.self)
    }
}

extension NgrokContracts2.IpPolicyRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ip_policy_rules"
        HTTP.Body.json(NgrokContracts2.IpPolicyRules.Request.Create.self)
    }
}

extension NgrokContracts2.IpPolicyRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ip_policy_rules"
        \.id
    }
}

extension NgrokContracts2.IpPolicyRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ip_policy_rules"
        \.id
        HTTP.Body.json(NgrokContracts2.IpPolicyRules.Request.Update.self)
    }
}

extension NgrokContracts2.IpPolicyRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ip_policy_rules"
        \.id
    }
}

extension NgrokContracts2.IpPolicyRules {
    public enum Request {}
}

extension NgrokContracts2.IpPolicyRules.Request {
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

extension NgrokContracts2.IpPolicyRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var cidr: String
        public var ipPolicyId: String
        public var description: String?
        public var metadata: String?

        public init(action: String, cidr: String, ipPolicyId: String, description: String? = nil, metadata: String? = nil) {
            self.action = action
            self.cidr = cidr
            self.ipPolicyId = ipPolicyId
            self.description = description
            self.metadata = metadata
        }
    }
}

extension NgrokContracts2.IpPolicyRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var description: String?
        public var metadata: String?

        public init(cidr: String? = nil, description: String? = nil, metadata: String? = nil) {
            self.cidr = cidr
            self.description = description
            self.metadata = metadata
        }
    }
}
