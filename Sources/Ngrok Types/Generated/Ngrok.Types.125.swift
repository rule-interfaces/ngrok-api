public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCredentials: Hashable, Sendable, JSON.Coded {
        public var awsAccessKeyId: String
        public var awsSecretAccessKey: String

        public init(awsAccessKeyId: String, awsSecretAccessKey: String) {
            self.awsAccessKeyId = awsAccessKeyId
            self.awsSecretAccessKey = awsSecretAccessKey
        }
    }
}
