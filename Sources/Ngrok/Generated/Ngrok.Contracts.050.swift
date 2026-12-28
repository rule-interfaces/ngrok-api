public import Ngrok_Types

extension Ngrok.Path.Edges {
    public struct HttpsStep: Sendable {
        package let contract: NgrokContracts.API
        package let edgeId: String
    }
}

extension Ngrok.Path.Edges {
    public func https(_ edgeId: String) -> Ngrok.Path.Edges.HttpsStep { .init(contract: contract, edgeId: edgeId) }
}
