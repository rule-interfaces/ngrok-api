public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventDestination: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var format: String?
        public var id: String?
        public var metadata: String?
        public var target: Ngrok.EventTarget?
        public var uri: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            format: String? = nil,
            id: String? = nil,
            metadata: String? = nil,
            target: Ngrok.EventTarget? = nil,
            uri: String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.format = format
            self.id = id
            self.metadata = metadata
            self.target = target
            self.uri = uri
        }
    }
}
