public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedAddr: Hashable, Sendable, JSON.Coded {
        public var addr: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var metadata: String?
        public var region: String?
        public var uri: String?

        public init(
            addr: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            metadata: String? = nil,
            region: String? = nil,
            uri: String? = nil
        ) {
            self.addr = addr
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.metadata = metadata
            self.region = region
            self.uri = uri
        }
    }
}
