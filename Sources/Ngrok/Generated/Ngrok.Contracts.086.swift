import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct SshCertificateAuthorities: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var sshCertificateAuthorities: Ngrok.Path.SshCertificateAuthorities { .init(contract: contract) }
}

extension Ngrok.Path.SshCertificateAuthorities {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SSHCertificateAuthorityList {
        try await self.contract.sshCertificateAuthorities.list(NgrokContracts2.SshCertificateAuthorities.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(
        description: String? = nil,
        ellipticCurve: String? = nil,
        keySize: Int64? = nil,
        metadata: String? = nil,
        privateKeyType: String? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.SSHCertificateAuthority {
        try await self.contract.sshCertificateAuthorities.create(
            NgrokContracts2.SshCertificateAuthorities.Request.Create(description: description, ellipticCurve: ellipticCurve, keySize: keySize, metadata: metadata, privateKeyType: privateKeyType)
        )
    }
}
