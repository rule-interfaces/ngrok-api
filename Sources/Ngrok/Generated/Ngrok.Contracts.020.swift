import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Backends.HttpResponse {
    public struct Item: Sendable {
        package let contract: NgrokContracts.API
        package let id: String
    }
}

extension Ngrok.Path.Backends.HttpResponse {
    public func callAsFunction(_ id: String) -> Ngrok.Path.Backends.HttpResponse.Item { .init(contract: contract, id: id) }
}

extension Ngrok.Path.Backends.HttpResponse.Item {
    public func get() async throws(Ngrok.Failure) -> Ngrok.HTTPResponseBackend { try await self.contract.backends.httpResponse.get(id: self.id) }

    public func update(
        body: String? = nil,
        description: String? = nil,
        headers: [String: String]? = nil,
        metadata: String? = nil,
        statusCode: Int64? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.HTTPResponseBackend {
        try await self.contract.backends.httpResponse.update(
            id: self.id,
            NgrokContracts1.Backends.HttpResponse.Request.Update(body: body, description: description, headers: headers, metadata: metadata, statusCode: statusCode)
        )
    }

    public func delete() async throws(Ngrok.Failure) { try await self.contract.backends.httpResponse.delete(id: self.id) }
}
