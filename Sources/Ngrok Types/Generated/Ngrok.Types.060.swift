public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventDestinationList: Hashable, Sendable, JSON.Coded {
        public var eventDestinations: [Ngrok.EventDestination]?
        public var nextPageUri: String?
        public var uri: String?

        public init(eventDestinations: [Ngrok.EventDestination]? = nil, nextPageUri: String? = nil, uri: String? = nil) {
            self.eventDestinations = eventDestinations
            self.nextPageUri = nextPageUri
            self.uri = uri
        }
    }
}
