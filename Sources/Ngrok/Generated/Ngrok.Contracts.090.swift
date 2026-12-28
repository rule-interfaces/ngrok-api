public import Coder
public import IETF_RFC_3339
import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct SshHostCertificates: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var sshHostCertificates: Ngrok.Path.SshHostCertificates { .init(contract: contract) }
}

extension Ngrok.Path.SshHostCertificates {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SSHHostCertificateList {
        try await self.contract.sshHostCertificates.list(NgrokContracts2.SshHostCertificates.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(
        publicKey: String,
        sshCertificateAuthorityId: String,
        description: String? = nil,
        metadata: String? = nil,
        principals: [String]? = nil,
        validAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.SSHHostCertificate {
        try await self.contract.sshHostCertificates.create(
            NgrokContracts2.SshHostCertificates.Request.Create(
                publicKey: publicKey,
                sshCertificateAuthorityId: sshCertificateAuthorityId,
                description: description,
                metadata: metadata,
                principals: principals,
                validAfter: validAfter,
                validUntil: validUntil
            )
        )
    }
}
