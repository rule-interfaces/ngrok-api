public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NgrokContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var sessions: NgrokContracts1.App.Sessions { get }
            var users: NgrokContracts1.App.Users { get }
        }
    }
}

extension NgrokContracts1.App: HTTP.Interface {}
