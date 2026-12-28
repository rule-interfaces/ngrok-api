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
    public struct IpRestrictions: IpRestrictions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.IpRestrictions.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.IPRestrictionList
            func create(_ request: NgrokContracts2.IpRestrictions.Request.Create) async throws(Ngrok.Failure) -> Ngrok.IPRestriction
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.IPRestriction
            func update(id: String, _ request: NgrokContracts2.IpRestrictions.Request.Update) async throws(Ngrok.Failure) -> Ngrok.IPRestriction
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.IpRestrictions: HTTP.Interface {}

extension NgrokContracts2.IpRestrictions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ip_restrictions"
        HTTP.Query.form(NgrokContracts2.IpRestrictions.Request.ListQuery.self)
    }
}

extension NgrokContracts2.IpRestrictions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ip_restrictions"
        HTTP.Body.json(NgrokContracts2.IpRestrictions.Request.Create.self)
    }
}

extension NgrokContracts2.IpRestrictions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ip_restrictions"
        \.id
    }
}

extension NgrokContracts2.IpRestrictions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ip_restrictions"
        \.id
        HTTP.Body.json(NgrokContracts2.IpRestrictions.Request.Update.self)
    }
}

extension NgrokContracts2.IpRestrictions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ip_restrictions"
        \.id
    }
}

extension NgrokContracts2.IpRestrictions {
    public enum Request {}
}

extension NgrokContracts2.IpRestrictions.Request {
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

extension NgrokContracts2.IpRestrictions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ipPolicyIds: [String]
        public var type: String
        public var description: String?
        public var enforced: Bool?
        public var metadata: String?

        public init(ipPolicyIds: [String], type: String, description: String? = nil, enforced: Bool? = nil, metadata: String? = nil) {
            self.ipPolicyIds = ipPolicyIds
            self.type = type
            self.description = description
            self.enforced = enforced
            self.metadata = metadata
        }
    }
}

extension NgrokContracts2.IpRestrictions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enforced: Bool?
        public var ipPolicyIds: [String]?
        public var metadata: String?

        public init(description: String? = nil, enforced: Bool? = nil, ipPolicyIds: [String]? = nil, metadata: String? = nil) {
            self.description = description
            self.enforced = enforced
            self.ipPolicyIds = ipPolicyIds
            self.metadata = metadata
        }
    }
}
