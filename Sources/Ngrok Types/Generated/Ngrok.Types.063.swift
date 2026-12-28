public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSourceList: Hashable, Sendable, JSON.Coded {
        public var sources: [Ngrok.EventSource]?
        public var uri: String?

        public init(sources: [Ngrok.EventSource]? = nil, uri: String? = nil) {
            self.sources = sources
            self.uri = uri
        }
    }
}
