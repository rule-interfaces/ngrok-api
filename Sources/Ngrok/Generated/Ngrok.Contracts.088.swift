import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct SshCredentials: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var sshCredentials: Ngrok.Path.SshCredentials { .init(contract: contract) }
}

extension Ngrok.Path.SshCredentials {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SSHCredentialList {
        try await self.contract.sshCredentials.list(NgrokContracts2.SshCredentials.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(publicKey: String, acl: [String]? = nil, description: String? = nil, metadata: String? = nil, ownerId: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SSHCredential {
        try await self.contract.sshCredentials.create(NgrokContracts2.SshCredentials.Request.Create(publicKey: publicKey, acl: acl, description: description, metadata: metadata, ownerId: ownerId))
    }
}
