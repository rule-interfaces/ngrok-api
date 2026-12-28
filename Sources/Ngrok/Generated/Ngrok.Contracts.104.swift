import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.Vaults.Item {
    public struct Secrets: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Vaults.Item {
    public var secrets: Ngrok.Path.Vaults.Item.Secrets { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Vaults.Item.Secrets {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SecretList {
        try await self.contract.vaults.secrets.list(id: self.id, NgrokContracts2.Vaults.Secrets.Request.ListQuery(beforeId: beforeId, limit: limit))
    }
}
