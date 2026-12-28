public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Ngrok_Types

extension NgrokContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AbuseReports: AbuseReports.Interface, Sendable {
        public protocol Interface {
            func create(_ request: NgrokContracts1.AbuseReports.Request.Create) async throws(Ngrok.Failure) -> Ngrok.AbuseReport
            func get(id: String) async throws(Ngrok.Failure) -> Ngrok.AbuseReport
        }
    }
}

extension NgrokContracts1.AbuseReports: HTTP.Interface {}

extension NgrokContracts1.AbuseReports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "abuse_reports"
        HTTP.Body.json(NgrokContracts1.AbuseReports.Request.Create.self)
    }
}

extension NgrokContracts1.AbuseReports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "abuse_reports"
        \.id
    }
}

extension NgrokContracts1.AbuseReports {
    public enum Request {}
}

extension NgrokContracts1.AbuseReports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var urls: [String]
        public var metadata: String?

        public init(urls: [String], metadata: String? = nil) {
            self.urls = urls
            self.metadata = metadata
        }
    }
}
