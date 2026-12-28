public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Ngrok_Contracts_1
public import Ngrok_Contracts_2

extension NgrokContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var abuseReports: NgrokContracts1.AbuseReports { get }
            var accessTokens: NgrokContracts1.AccessTokens { get }
            var agentIngresses: NgrokContracts1.AgentIngresses { get }
            var apiKeys: NgrokContracts1.ApiKeys { get }
            var app: NgrokContracts1.App { get }
            var backends: NgrokContracts1.Backends { get }
            var botUsers: NgrokContracts1.BotUsers { get }
            var certificateAuthorities: NgrokContracts1.CertificateAuthorities { get }
            var credentials: NgrokContracts1.Credentials { get }
            var edges: NgrokContracts1.Edges { get }
            var endpoints: NgrokContracts2.Endpoints { get }
            var eventDestinations: NgrokContracts2.EventDestinations { get }
            var eventSubscriptions: NgrokContracts2.EventSubscriptions { get }
            var ipPolicies: NgrokContracts2.IpPolicies { get }
            var ipPolicyRules: NgrokContracts2.IpPolicyRules { get }
            var ipRestrictions: NgrokContracts2.IpRestrictions { get }
            var reservedAddrs: NgrokContracts2.ReservedAddrs { get }
            var reservedDomains: NgrokContracts2.ReservedDomains { get }
            var serviceUsers: NgrokContracts2.ServiceUsers { get }
            var sshCertificateAuthorities: NgrokContracts2.SshCertificateAuthorities { get }
            var sshCredentials: NgrokContracts2.SshCredentials { get }
            var sshHostCertificates: NgrokContracts2.SshHostCertificates { get }
            var sshUserCertificates: NgrokContracts2.SshUserCertificates { get }
            var tlsCertificates: NgrokContracts2.TlsCertificates { get }
            var tunnelSessions: NgrokContracts2.TunnelSessions { get }
            var tunnels: NgrokContracts2.Tunnels { get }
            var vaultSecrets: NgrokContracts2.VaultSecrets { get }
            var vaults: NgrokContracts2.Vaults { get }
        }
    }
}

extension NgrokContracts.API: HTTP.Interface {}

extension NgrokContracts.API {
    public typealias AbuseReports = NgrokContracts1.AbuseReports
}

extension NgrokContracts.API {
    public typealias AccessTokens = NgrokContracts1.AccessTokens
}

extension NgrokContracts.API {
    public typealias AgentIngresses = NgrokContracts1.AgentIngresses
}

extension NgrokContracts.API {
    public typealias ApiKeys = NgrokContracts1.ApiKeys
}

extension NgrokContracts.API {
    public typealias App = NgrokContracts1.App
}

extension NgrokContracts.API {
    public typealias Backends = NgrokContracts1.Backends
}

extension NgrokContracts.API {
    public typealias BotUsers = NgrokContracts1.BotUsers
}

extension NgrokContracts.API {
    public typealias CertificateAuthorities = NgrokContracts1.CertificateAuthorities
}

extension NgrokContracts.API {
    public typealias Credentials = NgrokContracts1.Credentials
}

extension NgrokContracts.API {
    public typealias Edges = NgrokContracts1.Edges
}

extension NgrokContracts.API {
    public typealias Endpoints = NgrokContracts2.Endpoints
}

extension NgrokContracts.API {
    public typealias EventDestinations = NgrokContracts2.EventDestinations
}

extension NgrokContracts.API {
    public typealias EventSubscriptions = NgrokContracts2.EventSubscriptions
}

extension NgrokContracts.API {
    public typealias IpPolicies = NgrokContracts2.IpPolicies
}

extension NgrokContracts.API {
    public typealias IpPolicyRules = NgrokContracts2.IpPolicyRules
}

extension NgrokContracts.API {
    public typealias IpRestrictions = NgrokContracts2.IpRestrictions
}

extension NgrokContracts.API {
    public typealias ReservedAddrs = NgrokContracts2.ReservedAddrs
}

extension NgrokContracts.API {
    public typealias ReservedDomains = NgrokContracts2.ReservedDomains
}

extension NgrokContracts.API {
    public typealias ServiceUsers = NgrokContracts2.ServiceUsers
}

extension NgrokContracts.API {
    public typealias SshCertificateAuthorities = NgrokContracts2.SshCertificateAuthorities
}

extension NgrokContracts.API {
    public typealias SshCredentials = NgrokContracts2.SshCredentials
}

extension NgrokContracts.API {
    public typealias SshHostCertificates = NgrokContracts2.SshHostCertificates
}

extension NgrokContracts.API {
    public typealias SshUserCertificates = NgrokContracts2.SshUserCertificates
}

extension NgrokContracts.API {
    public typealias TlsCertificates = NgrokContracts2.TlsCertificates
}

extension NgrokContracts.API {
    public typealias TunnelSessions = NgrokContracts2.TunnelSessions
}

extension NgrokContracts.API {
    public typealias Tunnels = NgrokContracts2.Tunnels
}

extension NgrokContracts.API {
    public typealias VaultSecrets = NgrokContracts2.VaultSecrets
}

extension NgrokContracts.API {
    public typealias Vaults = NgrokContracts2.Vaults
}
