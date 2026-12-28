import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.AgentIngresses {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.AgentIngresses {
    public func callAsFunction(_ id: String) -> Ngrok.Path.AgentIngresses.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.AgentIngresses.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.AgentIngress { try await self.contract.agentIngresses.get(id: self.id) }

    public func update(certificateManagementPolicy: Ngrok.AgentIngressCertPolicy? = nil, description: String? = nil, metadata: String? = nil) async throws(Ngrok.Failure) -> Ngrok.AgentIngress {
        try await self.contract.agentIngresses.update(
            id: self.id,
            NgrokContracts1.AgentIngresses.Request.Update(certificateManagementPolicy: certificateManagementPolicy, description: description, metadata: metadata)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.agentIngresses.delete(id: self.id) }
}
