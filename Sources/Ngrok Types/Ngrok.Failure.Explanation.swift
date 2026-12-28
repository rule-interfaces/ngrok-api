import Coder_Macros
public import JSON
public import JSON_Macros

extension Ngrok.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("status_code")
        public var status: Int64?
        @Named("error_code")
        public var code: String?
        public var msg: String?

        public init(status: Int64? = nil, code: String? = nil, msg: String? = nil) {
            self.status = status
            self.code = code
            self.msg = msg
        }
    }
}
