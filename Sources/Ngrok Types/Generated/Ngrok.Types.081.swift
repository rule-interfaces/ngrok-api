public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceUser: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var name: String?
        public var roles: [String]?
        public var uri: String?

        public init(active: Bool? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: String? = nil, name: String? = nil, roles: [String]? = nil, uri: String? = nil) {
            self.active = active
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.roles = roles
            self.uri = uri
        }
    }
}
