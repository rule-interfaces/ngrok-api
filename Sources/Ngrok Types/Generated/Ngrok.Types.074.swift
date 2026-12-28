public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedAddrList: Hashable, Sendable, JSON.Coded {
        public var nextPageUri: String?
        public var reservedAddrs: [Ngrok.ReservedAddr]?
        public var uri: String?

        public init(nextPageUri: String? = nil, reservedAddrs: [Ngrok.ReservedAddr]? = nil, uri: String? = nil) {
            self.nextPageUri = nextPageUri
            self.reservedAddrs = reservedAddrs
            self.uri = uri
        }
    }
}
