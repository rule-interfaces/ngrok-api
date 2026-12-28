public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTargetDatadog: Hashable, Sendable, JSON.Coded {
        public var apiKey: String?
        public var authScheme: String?
        public var ddsite: String?
        public var ddtags: String?
        public var intakeHost: String?
        public var service: String?

        public init(apiKey: String? = nil, authScheme: String? = nil, ddsite: String? = nil, ddtags: String? = nil, intakeHost: String? = nil, service: String? = nil) {
            self.apiKey = apiKey
            self.authScheme = authScheme
            self.ddsite = ddsite
            self.ddtags = ddtags
            self.intakeHost = intakeHost
            self.service = service
        }
    }
}
