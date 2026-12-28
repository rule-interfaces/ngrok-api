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
    public struct EventSubscriptions: EventSubscriptions.Interface, Sendable {
        public protocol Interface {
            var sources: NgrokContracts2.EventSubscriptions.Sources { get }
            func list(_ query: NgrokContracts2.EventSubscriptions.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.EventSubscriptionList
            func create(_ request: NgrokContracts2.EventSubscriptions.Request.Create) async throws(Ngrok.Failure) -> Ngrok.EventSubscription
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.EventSubscription
            func update(id: String, _ request: NgrokContracts2.EventSubscriptions.Request.Update) async throws(Ngrok.Failure) -> Ngrok.EventSubscription
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.EventSubscriptions: HTTP.Interface {}

extension NgrokContracts2.EventSubscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "event_subscriptions"
        HTTP.Query.form(NgrokContracts2.EventSubscriptions.Request.ListQuery.self)
    }
}

extension NgrokContracts2.EventSubscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "event_subscriptions"
        HTTP.Body.json(NgrokContracts2.EventSubscriptions.Request.Create.self)
    }
}

extension NgrokContracts2.EventSubscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "event_subscriptions"
        \.id
    }
}

extension NgrokContracts2.EventSubscriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "event_subscriptions"
        \.id
        HTTP.Body.json(NgrokContracts2.EventSubscriptions.Request.Update.self)
    }
}

extension NgrokContracts2.EventSubscriptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "event_subscriptions"
        \.id
    }
}

extension NgrokContracts2.EventSubscriptions {
    public enum Request {}
}

extension NgrokContracts2.EventSubscriptions.Request {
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

extension NgrokContracts2.EventSubscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var destinationIds: [String]?
        public var metadata: String?
        public var sources: [Ngrok.EventSourceReplace]?

        public init(description: String? = nil, destinationIds: [String]? = nil, metadata: String? = nil, sources: [Ngrok.EventSourceReplace]? = nil) {
            self.description = description
            self.destinationIds = destinationIds
            self.metadata = metadata
            self.sources = sources
        }
    }
}

extension NgrokContracts2.EventSubscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var destinationIds: [String]?
        public var metadata: String?
        public var sources: [Ngrok.EventSourceReplace]?

        public init(description: String? = nil, destinationIds: [String]? = nil, metadata: String? = nil, sources: [Ngrok.EventSourceReplace]? = nil) {
            self.description = description
            self.destinationIds = destinationIds
            self.metadata = metadata
            self.sources = sources
        }
    }
}
