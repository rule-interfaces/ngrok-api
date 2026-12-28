public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAuth: Hashable, Sendable, JSON.Coded {
        public var creds: Ngrok.AWSCredentials?
        public var role: Ngrok.AWSRole?

        public init(creds: Ngrok.AWSCredentials? = nil, role: Ngrok.AWSRole? = nil) {
            self.creds = creds
            self.role = role
        }
    }
}
