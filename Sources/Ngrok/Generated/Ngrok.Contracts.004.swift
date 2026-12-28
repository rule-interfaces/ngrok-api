import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.AbuseReports {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.AbuseReports {
    public func callAsFunction(_ id: String) -> Ngrok.Path.AbuseReports.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.AbuseReports.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.AbuseReport { try await self.contract.abuseReports.get(id: self.id) }
}
