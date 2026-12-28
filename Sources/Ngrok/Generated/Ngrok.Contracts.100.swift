import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct VaultSecrets: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var vaultSecrets: Ngrok.Path.VaultSecrets { .init(contract: contract) }
}

extension Ngrok.Path.VaultSecrets {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SecretList {
        try await self.contract.vaultSecrets.list(NgrokContracts2.VaultSecrets.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(
        description: String? = nil,
        metadata: String? = nil,
        name: String? = nil,
        value: String? = nil,
        vaultId: String? = nil,
        vaultName: String? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.Secret {
        try await self.contract.vaultSecrets.create(
            NgrokContracts2.VaultSecrets.Request.Create(description: description, metadata: metadata, name: name, value: value, vaultId: vaultId, vaultName: vaultName)
        )
    }
}
