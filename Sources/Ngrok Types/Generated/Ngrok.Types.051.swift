public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointMutualTLSMutate: Hashable, Sendable, JSON.Coded {
        public var certificateAuthorityIds: [String]?
        public var enabled: Bool?

        public init(certificateAuthorityIds: [String]? = nil, enabled: Bool? = nil) {
            self.certificateAuthorityIds = certificateAuthorityIds
            self.enabled = enabled
        }
    }
}
