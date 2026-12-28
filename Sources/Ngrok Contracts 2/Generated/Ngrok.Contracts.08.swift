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
    public struct ReservedAddrs: ReservedAddrs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.ReservedAddrs.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.ReservedAddrList
            func create(_ request: NgrokContracts2.ReservedAddrs.Request.Create) async throws(Ngrok.Failure) -> Ngrok.ReservedAddr
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.ReservedAddr
            func update(id: String, _ request: NgrokContracts2.ReservedAddrs.Request.Update) async throws(Ngrok.Failure) -> Ngrok.ReservedAddr
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.ReservedAddrs: HTTP.Interface {}

extension NgrokContracts2.ReservedAddrs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "reserved_addrs"
        HTTP.Query.form(NgrokContracts2.ReservedAddrs.Request.ListQuery.self)
    }
}

extension NgrokContracts2.ReservedAddrs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "reserved_addrs"
        HTTP.Body.json(NgrokContracts2.ReservedAddrs.Request.Create.self)
    }
}

extension NgrokContracts2.ReservedAddrs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "reserved_addrs"
        \.id
    }
}

extension NgrokContracts2.ReservedAddrs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "reserved_addrs"
        \.id
        HTTP.Body.json(NgrokContracts2.ReservedAddrs.Request.Update.self)
    }
}

extension NgrokContracts2.ReservedAddrs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "reserved_addrs"
        \.id
    }
}

extension NgrokContracts2.ReservedAddrs {
    public enum Request {}
}

extension NgrokContracts2.ReservedAddrs.Request {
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

extension NgrokContracts2.ReservedAddrs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var metadata: String?
        public var region: String?

        public init(description: String? = nil, metadata: String? = nil, region: String? = nil) {
            self.description = description
            self.metadata = metadata
            self.region = region
        }
    }
}

extension NgrokContracts2.ReservedAddrs.Request {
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
