public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSubscriptionList: Hashable, Sendable, JSON.Coded {
        public var eventSubscriptions: [Ngrok.EventSubscription]?
        public var nextPageUri: String?
        public var uri: String?

        public init(eventSubscriptions: [Ngrok.EventSubscription]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.eventSubscriptions = eventSubscriptions
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
