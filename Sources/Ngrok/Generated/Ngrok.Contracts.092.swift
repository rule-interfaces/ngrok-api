public import Coder
public import IETF_RFC_3339
import Ngrok_Contracts_2
public import Ngrok_Types

extension Ngrok.Path {
    public struct SshUserCertificates: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var sshUserCertificates: Ngrok.Path.SshUserCertificates { .init(contract: contract) }
}

extension Ngrok.Path.SshUserCertificates {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.SSHUserCertificateList {
        try await self.contract.sshUserCertificates.list(NgrokContracts2.SshUserCertificates.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(
        publicKey: String,
        sshCertificateAuthorityId: String,
        criticalOptions: [String: String]? = nil,
        description: String? = nil,
        extensions: [String: String]? = nil,
        metadata: String? = nil,
        principals: [String]? = nil,
        validAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.SSHUserCertificate {
        try await self.contract.sshUserCertificates.create(
            NgrokContracts2.SshUserCertificates.Request.Create(
                publicKey: publicKey,
                sshCertificateAuthorityId: sshCertificateAuthorityId,
                criticalOptions: criticalOptions,
                description: description,
                extensions: extensions,
                metadata: metadata,
                principals: principals,
                validAfter: validAfter,
                validUntil: validUntil
            )
        )
    }
}
