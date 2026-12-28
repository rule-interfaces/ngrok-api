import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.ReservedDomains.Item {
    public struct Certificate: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.ReservedDomains.Item {
    public var certificate: Ngrok.Path.ReservedDomains.Item.Certificate { .init(contract: contract, id: id) }
}

extension Ngrok.Path.ReservedDomains.Item.Certificate {
    public func delete() async throws(Ngrok.Failure) { try await self.contract.reservedDomains.certificate.delete(id: self.id) }
}
