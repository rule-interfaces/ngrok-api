import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.ReservedDomains.Item {
    public struct CertificateManagementPolicy: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.ReservedDomains.Item {
    public var certificateManagementPolicy: Ngrok.Path.ReservedDomains.Item.CertificateManagementPolicy { .init(contract: contract, id: id) }
}

extension Ngrok.Path.ReservedDomains.Item.CertificateManagementPolicy {
    public func delete() async throws(Ngrok.Failure) { try await self.contract.reservedDomains.certificateManagementPolicy.delete(id: self.id) }
}
