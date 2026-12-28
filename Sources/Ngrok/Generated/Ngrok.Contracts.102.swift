import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct Vaults: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var vaults: Ngrok.Path.Vaults { .init(contract: contract) }
}

extension Ngrok.Path.Vaults {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.VaultList {
        try await self.contract.vaults.list(NgrokContracts2.Vaults.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(description: String? = nil, metadata: String? = nil, name: String? = nil) async throws(Ngrok.Failure) -> Ngrok.Vault {
        try await self.contract.vaults.create(NgrokContracts2.Vaults.Request.Create(description: description, metadata: metadata, name: name))
    }
}
