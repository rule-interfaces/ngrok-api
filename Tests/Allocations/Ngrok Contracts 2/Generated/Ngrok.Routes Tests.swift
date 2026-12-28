#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ngrok_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("NgrokContracts2.Endpoints.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.Endpoints.List.route) }
            Self.record("NgrokContracts2.Endpoints.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.Endpoints.Create.route) }
            Self.record("NgrokContracts2.Endpoints.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.Endpoints.Get.route) }
            Self.record("NgrokContracts2.Endpoints.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.Endpoints.Update.route) }
            Self.record("NgrokContracts2.Endpoints.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.Endpoints.Delete.route) }
            Self.record("NgrokContracts2.EventDestinations.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.EventDestinations.List.route) }
            Self.record("NgrokContracts2.EventDestinations.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.EventDestinations.Create.route) }
            Self.record("NgrokContracts2.EventDestinations.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.EventDestinations.Get.route) }
            Self.record("NgrokContracts2.EventDestinations.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.EventDestinations.Update.route) }
            Self.record("NgrokContracts2.EventDestinations.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.EventDestinations.Delete.route) }
            Self.record("NgrokContracts2.EventSubscriptions.Sources.List.route", expected: 3) { Benchmark.consume(NgrokContracts2.EventSubscriptions.Sources.List.route) }
            Self.record("NgrokContracts2.EventSubscriptions.Sources.Create.route", expected: 3) { Benchmark.consume(NgrokContracts2.EventSubscriptions.Sources.Create.route) }
            Self.record("NgrokContracts2.EventSubscriptions.Sources.Get.route", expected: 3) { Benchmark.consume(NgrokContracts2.EventSubscriptions.Sources.Get.route) }
            Self.record("NgrokContracts2.EventSubscriptions.Sources.Update.route", expected: 3) { Benchmark.consume(NgrokContracts2.EventSubscriptions.Sources.Update.route) }
            Self.record("NgrokContracts2.EventSubscriptions.Sources.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts2.EventSubscriptions.Sources.Delete.route) }
            Self.record("NgrokContracts2.EventSubscriptions.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.EventSubscriptions.List.route) }
            Self.record("NgrokContracts2.EventSubscriptions.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.EventSubscriptions.Create.route) }
            Self.record("NgrokContracts2.EventSubscriptions.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.EventSubscriptions.Get.route) }
            Self.record("NgrokContracts2.EventSubscriptions.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.EventSubscriptions.Update.route) }
            Self.record("NgrokContracts2.EventSubscriptions.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.EventSubscriptions.Delete.route) }
            Self.record("NgrokContracts2.IpPolicies.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpPolicies.List.route) }
            Self.record("NgrokContracts2.IpPolicies.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpPolicies.Create.route) }
            Self.record("NgrokContracts2.IpPolicies.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpPolicies.Get.route) }
            Self.record("NgrokContracts2.IpPolicies.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpPolicies.Update.route) }
            Self.record("NgrokContracts2.IpPolicies.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpPolicies.Delete.route) }
            Self.record("NgrokContracts2.IpPolicyRules.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpPolicyRules.List.route) }
            Self.record("NgrokContracts2.IpPolicyRules.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpPolicyRules.Create.route) }
            Self.record("NgrokContracts2.IpPolicyRules.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpPolicyRules.Get.route) }
            Self.record("NgrokContracts2.IpPolicyRules.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpPolicyRules.Update.route) }
            Self.record("NgrokContracts2.IpPolicyRules.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpPolicyRules.Delete.route) }
            Self.record("NgrokContracts2.IpRestrictions.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpRestrictions.List.route) }
            Self.record("NgrokContracts2.IpRestrictions.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpRestrictions.Create.route) }
            Self.record("NgrokContracts2.IpRestrictions.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpRestrictions.Get.route) }
            Self.record("NgrokContracts2.IpRestrictions.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpRestrictions.Update.route) }
            Self.record("NgrokContracts2.IpRestrictions.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.IpRestrictions.Delete.route) }
            Self.record("NgrokContracts2.ReservedAddrs.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.ReservedAddrs.List.route) }
            Self.record("NgrokContracts2.ReservedAddrs.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.ReservedAddrs.Create.route) }
            Self.record("NgrokContracts2.ReservedAddrs.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.ReservedAddrs.Get.route) }
            Self.record("NgrokContracts2.ReservedAddrs.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.ReservedAddrs.Update.route) }
            Self.record("NgrokContracts2.ReservedAddrs.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.ReservedAddrs.Delete.route) }
            Self.record("NgrokContracts2.ReservedDomains.Certificate.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts2.ReservedDomains.Certificate.Delete.route) }
            Self.record("NgrokContracts2.ReservedDomains.CertificateManagementPolicy.Delete.route", expected: 3) {
                Benchmark.consume(NgrokContracts2.ReservedDomains.CertificateManagementPolicy.Delete.route)
            }
            Self.record("NgrokContracts2.ReservedDomains.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.ReservedDomains.List.route) }
            Self.record("NgrokContracts2.ReservedDomains.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.ReservedDomains.Create.route) }
            Self.record("NgrokContracts2.ReservedDomains.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.ReservedDomains.Get.route) }
            Self.record("NgrokContracts2.ReservedDomains.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.ReservedDomains.Update.route) }
            Self.record("NgrokContracts2.ReservedDomains.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.ReservedDomains.Delete.route) }
            Self.record("NgrokContracts2.ServiceUsers.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.ServiceUsers.List.route) }
            Self.record("NgrokContracts2.ServiceUsers.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.ServiceUsers.Create.route) }
            Self.record("NgrokContracts2.ServiceUsers.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.ServiceUsers.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("NgrokContracts2.ServiceUsers.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.ServiceUsers.Update.route) }
            Self.record("NgrokContracts2.ServiceUsers.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.ServiceUsers.Delete.route) }
            Self.record("NgrokContracts2.SshCertificateAuthorities.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshCertificateAuthorities.List.route) }
            Self.record("NgrokContracts2.SshCertificateAuthorities.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshCertificateAuthorities.Create.route) }
            Self.record("NgrokContracts2.SshCertificateAuthorities.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshCertificateAuthorities.Get.route) }
            Self.record("NgrokContracts2.SshCertificateAuthorities.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshCertificateAuthorities.Update.route) }
            Self.record("NgrokContracts2.SshCertificateAuthorities.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshCertificateAuthorities.Delete.route) }
            Self.record("NgrokContracts2.SshCredentials.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshCredentials.List.route) }
            Self.record("NgrokContracts2.SshCredentials.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshCredentials.Create.route) }
            Self.record("NgrokContracts2.SshCredentials.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshCredentials.Get.route) }
            Self.record("NgrokContracts2.SshCredentials.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshCredentials.Update.route) }
            Self.record("NgrokContracts2.SshCredentials.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshCredentials.Delete.route) }
            Self.record("NgrokContracts2.SshHostCertificates.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshHostCertificates.List.route) }
            Self.record("NgrokContracts2.SshHostCertificates.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshHostCertificates.Create.route) }
            Self.record("NgrokContracts2.SshHostCertificates.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshHostCertificates.Get.route) }
            Self.record("NgrokContracts2.SshHostCertificates.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshHostCertificates.Update.route) }
            Self.record("NgrokContracts2.SshHostCertificates.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshHostCertificates.Delete.route) }
            Self.record("NgrokContracts2.SshUserCertificates.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshUserCertificates.List.route) }
            Self.record("NgrokContracts2.SshUserCertificates.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshUserCertificates.Create.route) }
            Self.record("NgrokContracts2.SshUserCertificates.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshUserCertificates.Get.route) }
            Self.record("NgrokContracts2.SshUserCertificates.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshUserCertificates.Update.route) }
            Self.record("NgrokContracts2.SshUserCertificates.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.SshUserCertificates.Delete.route) }
            Self.record("NgrokContracts2.TlsCertificates.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.TlsCertificates.List.route) }
            Self.record("NgrokContracts2.TlsCertificates.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.TlsCertificates.Create.route) }
            Self.record("NgrokContracts2.TlsCertificates.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.TlsCertificates.Get.route) }
            Self.record("NgrokContracts2.TlsCertificates.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.TlsCertificates.Update.route) }
            Self.record("NgrokContracts2.TlsCertificates.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.TlsCertificates.Delete.route) }
            Self.record("NgrokContracts2.TunnelSessions.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.TunnelSessions.List.route) }
            Self.record("NgrokContracts2.TunnelSessions.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.TunnelSessions.Get.route) }
            Self.record("NgrokContracts2.TunnelSessions.Restart.route", expected: 3) { Benchmark.consume(NgrokContracts2.TunnelSessions.Restart.route) }
            Self.record("NgrokContracts2.TunnelSessions.Stop.route", expected: 3) { Benchmark.consume(NgrokContracts2.TunnelSessions.Stop.route) }
            Self.record("NgrokContracts2.TunnelSessions.Update.route", expected: 3) { Benchmark.consume(NgrokContracts2.TunnelSessions.Update.route) }
            Self.record("NgrokContracts2.Tunnels.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.Tunnels.List.route) }
            Self.record("NgrokContracts2.Tunnels.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.Tunnels.Get.route) }
            Self.record("NgrokContracts2.VaultSecrets.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.VaultSecrets.List.route) }
            Self.record("NgrokContracts2.VaultSecrets.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.VaultSecrets.Create.route) }
            Self.record("NgrokContracts2.VaultSecrets.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.VaultSecrets.Get.route) }
            Self.record("NgrokContracts2.VaultSecrets.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.VaultSecrets.Update.route) }
            Self.record("NgrokContracts2.VaultSecrets.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.VaultSecrets.Delete.route) }
            Self.record("NgrokContracts2.Vaults.Secrets.List.route", expected: 3) { Benchmark.consume(NgrokContracts2.Vaults.Secrets.List.route) }
            Self.record("NgrokContracts2.Vaults.List.route", expected: 2) { Benchmark.consume(NgrokContracts2.Vaults.List.route) }
            Self.record("NgrokContracts2.Vaults.Create.route", expected: 2) { Benchmark.consume(NgrokContracts2.Vaults.Create.route) }
            Self.record("NgrokContracts2.Vaults.Get.route", expected: 2) { Benchmark.consume(NgrokContracts2.Vaults.Get.route) }
            Self.record("NgrokContracts2.Vaults.Update.route", expected: 2) { Benchmark.consume(NgrokContracts2.Vaults.Update.route) }
            Self.record("NgrokContracts2.Vaults.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts2.Vaults.Delete.route) }
        }
    }
#endif
