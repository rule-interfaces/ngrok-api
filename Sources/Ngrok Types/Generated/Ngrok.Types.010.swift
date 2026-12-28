public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSession: Hashable, Sendable, JSON.Coded {
        public var applicationUser: Ngrok.Ref?
        public var browserSession: Ngrok.BrowserSession?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var edge: Ngrok.Ref?
        public var endpoint: Ngrok.Ref?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var lastActive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publicUrl: String?
        public var route: Ngrok.Ref?
        public var uri: String?

        public init(
            applicationUser: Ngrok.Ref? = nil,
            browserSession: Ngrok.BrowserSession? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            edge: Ngrok.Ref? = nil,
            endpoint: Ngrok.Ref? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastActive: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publicUrl: String? = nil,
            route: Ngrok.Ref? = nil,
            uri: String? = nil
        ) {
            self.applicationUser = applicationUser
            self.browserSession = browserSession
            self.createdAt = createdAt
            self.edge = edge
            self.endpoint = endpoint
            self.expiresAt = expiresAt
            self.id = id
            self.lastActive = lastActive
            self.publicUrl = publicUrl
            self.route = route
            self.uri = uri
        }
    }
}
