import Ngrok_Contracts_1
public import Ngrok_Types

extension Ngrok.Path.Backends {
    public struct HttpResponse: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path.Backends {
    public var httpResponse: Ngrok.Path.Backends.HttpResponse { .init(contract: contract) }
}

extension Ngrok.Path.Backends.HttpResponse {
    public func list(beforeId: String? = nil, limit: String? = nil) async throws(Ngrok.Failure) -> Ngrok.HTTPResponseBackendList {
        try await self.contract.backends.httpResponse.list(NgrokContracts1.Backends.HttpResponse.Request.ListQuery(beforeId: beforeId, limit: limit))
    }

    public func create(
        body: String? = nil,
        description: String? = nil,
        headers: [String: String]? = nil,
        metadata: String? = nil,
        statusCode: Int64? = nil
    ) async throws(Ngrok.Failure) -> Ngrok.HTTPResponseBackend {
        try await self.contract.backends.httpResponse.create(
            NgrokContracts1.Backends.HttpResponse.Request.Create(body: body, description: description, headers: headers, metadata: metadata, statusCode: statusCode)
        )
    }
}
