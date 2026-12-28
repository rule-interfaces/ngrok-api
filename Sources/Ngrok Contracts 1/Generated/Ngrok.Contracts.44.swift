public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NgrokContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edges: Edges.Interface, Sendable {
        public protocol Interface {
            var https: NgrokContracts1.Edges.Https { get }
            var tcp: NgrokContracts1.Edges.Tcp { get }
            var tls: NgrokContracts1.Edges.Tls { get }
        }
    }
}

extension NgrokContracts1.Edges: HTTP.Interface {}
