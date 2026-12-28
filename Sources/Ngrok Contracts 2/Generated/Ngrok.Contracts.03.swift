public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts2.EventSubscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sources: Sources.Interface, Sendable {
        public protocol Interface {
            func list(subscriptionId: String) async throws(Ngrok.Failure) -> Ngrok.EventSourceList
            func create(subscriptionId: String, _ request: NgrokContracts2.EventSubscriptions.Sources.Request.Create) async throws(Ngrok.Failure) -> Ngrok.EventSource
            func get(subscriptionId: String, type: String) async throws(Ngrok.Failure) -> Ngrok.EventSource
            func update(subscriptionId: String, type: String, _ request: NgrokContracts2.EventSubscriptions.Sources.Request.Update) async throws(Ngrok.Failure) -> Ngrok.EventSource
            func delete(subscriptionId: String, type: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.EventSubscriptions.Sources: HTTP.Interface {}

extension NgrokContracts2.EventSubscriptions.Sources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "event_subscriptions"
        \.subscriptionId
        "sources"
    }
}

extension NgrokContracts2.EventSubscriptions.Sources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "event_subscriptions"
        \.subscriptionId
        "sources"
        HTTP.Body.json(NgrokContracts2.EventSubscriptions.Sources.Request.Create.self)
    }
}

extension NgrokContracts2.EventSubscriptions.Sources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "event_subscriptions"
        \.subscriptionId
        "sources"
        \.type
    }
}

extension NgrokContracts2.EventSubscriptions.Sources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "event_subscriptions"
        \.subscriptionId
        "sources"
        \.type
        HTTP.Body.json(NgrokContracts2.EventSubscriptions.Sources.Request.Update.self)
    }
}

extension NgrokContracts2.EventSubscriptions.Sources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "event_subscriptions"
        \.subscriptionId
        "sources"
        \.type
    }
}

extension NgrokContracts2.EventSubscriptions.Sources {
    public enum Request {}
}

extension NgrokContracts2.EventSubscriptions.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension NgrokContracts2.EventSubscriptions.Sources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}
