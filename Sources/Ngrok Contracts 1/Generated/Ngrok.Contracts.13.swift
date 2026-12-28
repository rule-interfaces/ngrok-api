public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NgrokContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backends: Backends.Interface, Sendable {
        public protocol Interface {
            var failover: NgrokContracts1.Backends.Failover { get }
            var httpResponse: NgrokContracts1.Backends.HttpResponse { get }
            var `static`: NgrokContracts1.Backends.Static { get }
            var tunnelGroup: NgrokContracts1.Backends.TunnelGroup { get }
            var weighted: NgrokContracts1.Backends.Weighted { get }
        }
    }
}

extension NgrokContracts1.Backends: HTTP.Interface {}
