public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTargetKinesis: Hashable, Sendable, JSON.Coded {
        public var auth: Ngrok.AWSAuth?
        public var streamArn: String?

        public init(auth: Ngrok.AWSAuth? = nil, streamArn: String? = nil) {
            self.auth = auth
            self.streamArn = streamArn
        }
    }
}
