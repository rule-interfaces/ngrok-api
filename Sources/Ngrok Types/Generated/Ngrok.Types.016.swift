public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPResponseBackend: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var headers: [String: String]?
        public var id: String?
        public var metadata: String?
        public var statusCode: Int64?
        public var uri: String?

        public init(
            body: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            headers: [String: String]? = nil,
            id: String? = nil,
            metadata: String? = nil,
            statusCode: Int64? = nil,
            uri: String? = nil
        ) {
            self.body = body
            self.createdAt = createdAt
            self.description = description
            self.headers = headers
            self.id = id
            self.metadata = metadata
            self.statusCode = statusCode
            self.uri = uri
        }
    }
}
