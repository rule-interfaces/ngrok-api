import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.ReservedDomains {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.ReservedDomains {
    public func callAsFunction(_ id: String) -> Ngrok.Path.ReservedDomains.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.ReservedDomains.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.ReservedDomain { try await self.contract.reservedDomains.get(id: self.id) }

    public func update(
        certificateId: String? = nil,
        certificateManagementPolicy: Ngrok.ReservedDomainCertPolicy? = nil,
        description: String? = nil,
        metadata: String? = nil,
        resolvesTo: [Ngrok.ReservedDomainResolvesToEntry]? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.ReservedDomain {
        try await self.contract.reservedDomains.update(
            id: self.id,
            NgrokContracts2.ReservedDomains.Request.Update(
                certificateId: certificateId,
                certificateManagementPolicy: certificateManagementPolicy,
                description: description,
                metadata: metadata,
                resolvesTo: resolvesTo
            )
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.reservedDomains.delete(id: self.id) }
}
