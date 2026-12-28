import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path {
    public struct AbuseReports: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var abuseReports: Ngrok.Path.AbuseReports { .init(contract: contract) }
}

extension Ngrok.Path.AbuseReports {
    public func create(urls: [String], metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.AbuseReport {
        try await self.contract.abuseReports.create(NgrokContracts1.AbuseReports.Request.Create(urls: urls, metadata: metadata))
    }
}
