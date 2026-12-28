public import Ngrok_Types

extension Ngrok.Path {
    public struct App: Sendable {
        package let contract: NgrokContracts.API
    }
}

extension Ngrok.Path {
    public var app: Ngrok.Path.App { .init(contract: contract) }
}
