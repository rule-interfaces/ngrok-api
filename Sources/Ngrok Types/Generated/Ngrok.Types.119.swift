public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TLSCertificateSANs: Hashable, Sendable, JSON.Coded {
        public var dnsNames: [String]?
        public var ips: [String]?

        public init(dnsNames: [String]? = nil, ips: [String]? = nil) {
            self.dnsNames = dnsNames
            self.ips = ips
        }
    }
}
