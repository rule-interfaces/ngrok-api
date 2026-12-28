public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Endpoint: Hashable, Sendable, JSON.Coded {
        public var bindings: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var domain: Ngrok.Ref?
        public var edge: Ngrok.Ref?
        public var host: String?
        public var hostport: String?
        public var id: String?
        public var metadata: String?
        public var name: String?
        public var poolingEnabled: Bool?
        public var port: Int64?
        public var principal: Ngrok.Ref?
        public var proto: String?
        public var publicUrl: String?
        public var region: String?
        public var scheme: String?
        public var tcpAddr: Ngrok.Ref?
        public var trafficPolicy: String?
        public var tunnel: Ngrok.Ref?
        public var tunnelSession: Ngrok.Ref?
        public var type: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var upstreamProtocol: String?
        public var upstreamUrl: String?
        public var uri: String?
        public var url: String?

        public init(
            bindings: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            domain: Ngrok.Ref? = nil,
            edge: Ngrok.Ref? = nil,
            host: String? = nil,
            hostport: String? = nil,
            id: String? = nil,
            metadata: String? = nil,
            name: String? = nil,
            poolingEnabled: Bool? = nil,
            port: Int64? = nil,
            principal: Ngrok.Ref? = nil,
            proto: String? = nil,
            publicUrl: String? = nil,
            region: String? = nil,
            scheme: String? = nil,
            tcpAddr: Ngrok.Ref? = nil,
            trafficPolicy: String? = nil,
            tunnel: Ngrok.Ref? = nil,
            tunnelSession: Ngrok.Ref? = nil,
            type: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            upstreamProtocol: String? = nil,
            upstreamUrl: String? = nil,
            uri: String? = nil,
            url: String? = nil
        ) {
            self.bindings = bindings
            self.createdAt = createdAt
            self.description = description
            self.domain = domain
            self.edge = edge
            self.host = host
            self.hostport = hostport
            self.id = id
            self.metadata = metadata
            self.name = name
            self.poolingEnabled = poolingEnabled
            self.port = port
            self.principal = principal
            self.proto = proto
            self.publicUrl = publicUrl
            self.region = region
            self.scheme = scheme
            self.tcpAddr = tcpAddr
            self.trafficPolicy = trafficPolicy
            self.tunnel = tunnel
            self.tunnelSession = tunnelSession
            self.type = type
            self.updatedAt = updatedAt
            self.upstreamProtocol = upstreamProtocol
            self.upstreamUrl = upstreamUrl
            self.uri = uri
            self.url = url
        }
    }
}
