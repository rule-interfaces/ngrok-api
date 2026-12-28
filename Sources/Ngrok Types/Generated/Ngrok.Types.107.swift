public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointOAuthGitHub: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var emailAddresses: [String]?
        public var emailDomains: [String]?
        public var organizations: [String]?
        public var scopes: [String]?
        public var teams: [String]?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            emailAddresses: [String]? = nil,
            emailDomains: [String]? = nil,
            organizations: [String]? = nil,
            scopes: [String]? = nil,
            teams: [String]? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.emailAddresses = emailAddresses
            self.emailDomains = emailDomains
            self.organizations = organizations
            self.scopes = scopes
            self.teams = teams
        }
    }
}
