public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Ngrok_Types

extension NgrokContracts2.ReservedDomains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CertificateManagementPolicy: CertificateManagementPolicy.Interface, Sendable {
        public protocol Interface {
            func delete(id: String) async throws(Ngrok.Failure)
        }
    }
}

extension NgrokContracts2.ReservedDomains.CertificateManagementPolicy: HTTP.Interface {}

extension NgrokContracts2.ReservedDomains.CertificateManagementPolicy.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "reserved_domains"
        \.id
        "certificate_management_policy"
    }
}
