public import Ngrok_Types

extension Ngrok {
    public struct Path: Sendable {
        package let contract: NgrokContracts.API

        public init(_ api: NgrokContracts.API) { contract = api }
    }
}
