public import Ngrok_Types

extension Ngrok.Path {
    public struct Edges: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var edges: Ngrok.Path.Edges { .init(contract: contract) }
}
