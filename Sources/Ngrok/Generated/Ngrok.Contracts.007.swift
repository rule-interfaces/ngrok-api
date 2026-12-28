import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path {
    public struct AgentIngresses: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var agentIngresses: Ngrok.Path.AgentIngresses { .init(contract: contract) }
}

extension Ngrok.Path.AgentIngresses {
    public func list(beforeId: String? = nil, limit: String? = nil, filter: String? = nil) async throws(Ngrok.Failure) -> Ngrok.AgentIngressList {
        try await self.contract.agentIngresses.list(NgrokContracts1.AgentIngresses.Request.ListQuery(beforeId: beforeId, limit: limit, filter: filter))
    }

    public func create(
        domain: String,
        certificateManagementPolicy: Ngrok.AgentIngressCertPolicy? = nil,
        description: String? = nil,
        metadata: String? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.AgentIngress {
        try await self.contract.agentIngresses.create(
            NgrokContracts1.AgentIngresses.Request.Create(domain: domain, certificateManagementPolicy: certificateManagementPolicy, description: description, metadata: metadata)
        )
    }
}
