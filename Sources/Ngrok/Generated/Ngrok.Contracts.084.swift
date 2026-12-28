import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct ServiceUsers: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var serviceUsers: Ngrok.Path.ServiceUsers { .init(contract: contract) }
}

extension Ngrok.Path.ServiceUsers {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.ServiceUserList {
        try await self.contract.serviceUsers.list(NgrokContracts2.ServiceUsers.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(active: Bool? = nil, name: String? = nil, roles: [String]? = nil) async throws(Ngrok.Failure) -> Ngrok.ServiceUser {
        try await self.contract.serviceUsers.create(NgrokContracts2.ServiceUsers.Request.Create(active: active, name: name, roles: roles))
    }
}
