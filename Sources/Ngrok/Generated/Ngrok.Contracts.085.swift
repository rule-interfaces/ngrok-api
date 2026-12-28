import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path.ServiceUsers {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.ServiceUsers {
    public func callAsFunction(_ id: String) -> Ngrok.Path.ServiceUsers.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.ServiceUsers.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.ServiceUser { try await self.contract.serviceUsers.get(id: self.id) }

    public func update(active: Bool? = nil, name: String? = nil, roles: [String]? = nil) async throws(Ngrok.Failure) -> Ngrok.ServiceUser {
        try await self.contract.serviceUsers.update(id: self.id, NgrokContracts2.ServiceUsers.Request.Update(active: active, name: name, roles: roles))
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.serviceUsers.delete(id: self.id) }
}
