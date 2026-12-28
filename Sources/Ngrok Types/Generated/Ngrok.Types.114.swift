public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTargetCloudwatchLogs: Hashable, Sendable, JSON.Coded {
        public var auth: Ngrok.AWSAuth?
        public var logGroupArn: String?

        public init(auth: Ngrok.AWSAuth? = nil, logGroupArn: String? = nil) {
            self.auth = auth
            self.logGroupArn = logGroupArn
        }
    }
}
