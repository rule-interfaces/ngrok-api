public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTargetFirehose: Hashable, Sendable, JSON.Coded {
        public var auth: Ngrok.AWSAuth?
        public var deliveryStreamArn: String?

        public init(auth: Ngrok.AWSAuth? = nil, deliveryStreamArn: String? = nil) {
            self.auth = auth
            self.deliveryStreamArn = deliveryStreamArn
        }
    }
}
