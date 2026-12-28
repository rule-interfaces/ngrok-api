public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointOAuthProvider: Hashable, Sendable, JSON.Coded {
        public var amazon: Ngrok.EndpointOAuthAmazon?
        public var facebook: Ngrok.EndpointOAuthFacebook?
        public var github: Ngrok.EndpointOAuthGitHub?
        public var gitlab: Ngrok.EndpointOAuthGitLab?
        public var google: Ngrok.EndpointOAuthGoogle?
        public var linkedin: Ngrok.EndpointOAuthLinkedIn?
        public var microsoft: Ngrok.EndpointOAuthMicrosoft?
        public var twitch: Ngrok.EndpointOAuthTwitch?

        public init(
            amazon: Ngrok.EndpointOAuthAmazon? = nil,
            facebook: Ngrok.EndpointOAuthFacebook? = nil,
            github: Ngrok.EndpointOAuthGitHub? = nil,
            gitlab: Ngrok.EndpointOAuthGitLab? = nil,
            google: Ngrok.EndpointOAuthGoogle? = nil,
            linkedin: Ngrok.EndpointOAuthLinkedIn? = nil,
            microsoft: Ngrok.EndpointOAuthMicrosoft? = nil,
            twitch: Ngrok.EndpointOAuthTwitch? = nil
        ) {
            self.amazon = amazon
            self.facebook = facebook
            self.github = github
            self.gitlab = gitlab
            self.google = google
            self.linkedin = linkedin
            self.microsoft = microsoft
            self.twitch = twitch
        }
    }
}
