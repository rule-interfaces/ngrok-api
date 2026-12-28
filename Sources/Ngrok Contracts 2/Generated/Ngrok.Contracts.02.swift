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
    public struct EventDestinations: EventDestinations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: NgrokContracts2.EventDestinations.Request.ListQuery) async throws(Ngrok.Failure) -> Ngrok.EventDestinationList
            func create(_ request: NgrokContracts2.EventDestinations.Request.Create) async throws(Ngrok.Failure) -> Ngrok.EventDestination
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.EventDestination
            func update(id: String, _ request: NgrokContracts2.EventDestinations.Request.Update) async throws(Ngrok.Failure) -> Ngrok.EventDestination
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.EventDestinations: HTTP.Interface {}

extension NgrokContracts2.EventDestinations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "event_destinations"
        HTTP.Query.form(NgrokContracts2.EventDestinations.Request.ListQuery.self)
    }
}

extension NgrokContracts2.EventDestinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "event_destinations"
        HTTP.Body.json(NgrokContracts2.EventDestinations.Request.Create.self)
    }
}

extension NgrokContracts2.EventDestinations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "event_destinations"
        \.id
    }
}

extension NgrokContracts2.EventDestinations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "event_destinations"
        \.id
        HTTP.Body.json(NgrokContracts2.EventDestinations.Request.Update.self)
    }
}

extension NgrokContracts2.EventDestinations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "event_destinations"
        \.id
    }
}

extension NgrokContracts2.EventDestinations {
    public enum Request {}
}

extension NgrokContracts2.EventDestinations.Request {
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

extension NgrokContracts2.EventDestinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var format: String?
        public var metadata: String?
        public var target: Ngrok.EventTarget?

        public init(description: String? = nil, format: String? = nil, metadata: String? = nil, target: Ngrok.EventTarget? = nil) {
            self.description = description
            self.format = format
            self.metadata = metadata
            self.target = target
        }
    }
}

extension NgrokContracts2.EventDestinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var format: String?
        public var metadata: String?
        public var target: Ngrok.EventTarget?

        public init(description: String? = nil, format: String? = nil, metadata: String? = nil, target: Ngrok.EventTarget? = nil) {
            self.description = description
            self.format = format
            self.metadata = metadata
            self.target = target
        }
    }
}
