import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct ReservedDomains: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var reservedDomains: Ngrok.Path.ReservedDomains { .init(contract: contract) }
}

extension Ngrok.Path.ReservedDomains {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.ReservedDomainList {
        try await self.contract.reservedDomains.list(NgrokContracts2.ReservedDomains.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(
        certificateId: String? = nil,
        certificateManagementPolicy: Ngrok.ReservedDomainCertPolicy? = nil,
        description: String? = nil,
        domain: String? = nil,
        metadata: String? = nil,
        region: String? = nil,
        resolvesTo: [Ngrok.ReservedDomainResolvesToEntry]? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.ReservedDomain {
        try await self.contract.reservedDomains.create(
            NgrokContracts2.ReservedDomains.Request.Create(
                certificateId: certificateId,
                certificateManagementPolicy: certificateManagementPolicy,
                description: description,
                domain: domain,
                metadata: metadata,
                region: region,
                resolvesTo: resolvesTo
            )
        )
    }
}
