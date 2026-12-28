public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSubscription: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var destinations: [Ngrok.Ref]?
        public var id: String?
        public var metadata: String?
        public var sources: [Ngrok.EventSource]?
        public var uri: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            destinations: [Ngrok.Ref]? = nil,
            id: String? = nil,
            metadata: String? = nil,
            sources: [Ngrok.EventSource]? = nil,
            uri: String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.destinations = destinations
            self.id = id
            self.metadata = metadata
            self.sources = sources
            self.uri = uri
        }
    }
}
