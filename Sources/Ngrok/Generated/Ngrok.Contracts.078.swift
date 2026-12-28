import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct ReservedAddrs: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var reservedAddrs: Ngrok.Path.ReservedAddrs { .init(contract: contract) }
}

extension Ngrok.Path.ReservedAddrs {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.ReservedAddrList {
        try await self.contract.reservedAddrs.list(NgrokContracts2.ReservedAddrs.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(description: String? = nil, metadata: String? = nil, region: String? = nil) async throws(Ngrok.Failure) -> Ngrok.ReservedAddr {
        try await self.contract.reservedAddrs.create(NgrokContracts2.ReservedAddrs.Request.Create(description: description, metadata: metadata, region: region))
    }
}
