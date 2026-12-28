public import Ngrok_Types

extension Ngrok.Path {
    public struct Backends: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var backends: Ngrok.Path.Backends { .init(contract: contract) }
}
