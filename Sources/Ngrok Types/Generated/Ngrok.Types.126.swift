public import JSON
public import JSON_Macros

extension Ngrok {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSRole: Hashable, Sendable, JSON.Coded {
        public var roleArn: String

        public init(roleArn: String) {
            self.roleArn = roleArn
        }
    }
}
