#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ngrok_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("NgrokContracts1.AbuseReports.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.AbuseReports.Create.route) }
            Self.record("NgrokContracts1.AbuseReports.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.AbuseReports.Get.route) }
            Self.record("NgrokContracts1.AccessTokens.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.AccessTokens.List.route) }
            Self.record("NgrokContracts1.AccessTokens.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.AccessTokens.Create.route) }
            Self.record("NgrokContracts1.AccessTokens.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.AccessTokens.Get.route) }
            Self.record("NgrokContracts1.AccessTokens.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.AccessTokens.Update.route) }
            Self.record("NgrokContracts1.AccessTokens.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.AccessTokens.Delete.route) }
            Self.record("NgrokContracts1.AccessTokens.Revoke.route", expected: 3) { Benchmark.consume(NgrokContracts1.AccessTokens.Revoke.route) }
            Self.record("NgrokContracts1.AgentIngresses.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.AgentIngresses.List.route) }
            Self.record("NgrokContracts1.AgentIngresses.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.AgentIngresses.Create.route) }
            Self.record("NgrokContracts1.AgentIngresses.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.AgentIngresses.Get.route) }
            Self.record("NgrokContracts1.AgentIngresses.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.AgentIngresses.Update.route) }
            Self.record("NgrokContracts1.AgentIngresses.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.AgentIngresses.Delete.route) }
            Self.record("NgrokContracts1.ApiKeys.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.ApiKeys.List.route) }
            Self.record("NgrokContracts1.ApiKeys.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.ApiKeys.Create.route) }
            Self.record("NgrokContracts1.ApiKeys.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.ApiKeys.Get.route) }
            Self.record("NgrokContracts1.ApiKeys.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.ApiKeys.Update.route) }
            Self.record("NgrokContracts1.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.ApiKeys.Delete.route) }
            Self.record("NgrokContracts1.App.Sessions.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.App.Sessions.List.route) }
            Self.record("NgrokContracts1.App.Sessions.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.App.Sessions.Get.route) }
            Self.record("NgrokContracts1.App.Sessions.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.App.Sessions.Delete.route) }
            Self.record("NgrokContracts1.App.Users.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.App.Users.List.route) }
            Self.record("NgrokContracts1.App.Users.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.App.Users.Get.route) }
            Self.record("NgrokContracts1.App.Users.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.App.Users.Delete.route) }
            Self.record("NgrokContracts1.Backends.Failover.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Failover.List.route) }
            Self.record("NgrokContracts1.Backends.Failover.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Failover.Create.route) }
            Self.record("NgrokContracts1.Backends.Failover.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Failover.Get.route) }
            Self.record("NgrokContracts1.Backends.Failover.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Failover.Update.route) }
            Self.record("NgrokContracts1.Backends.Failover.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Failover.Delete.route) }
            Self.record("NgrokContracts1.Backends.HttpResponse.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.HttpResponse.List.route) }
            Self.record("NgrokContracts1.Backends.HttpResponse.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.HttpResponse.Create.route) }
            Self.record("NgrokContracts1.Backends.HttpResponse.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.HttpResponse.Get.route) }
            Self.record("NgrokContracts1.Backends.HttpResponse.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.HttpResponse.Update.route) }
            Self.record("NgrokContracts1.Backends.HttpResponse.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.HttpResponse.Delete.route) }
            Self.record("NgrokContracts1.Backends.Static.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Static.List.route) }
            Self.record("NgrokContracts1.Backends.Static.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Static.Create.route) }
            Self.record("NgrokContracts1.Backends.Static.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Static.Get.route) }
            Self.record("NgrokContracts1.Backends.Static.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Static.Update.route) }
            Self.record("NgrokContracts1.Backends.Static.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Static.Delete.route) }
            Self.record("NgrokContracts1.Backends.TunnelGroup.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.TunnelGroup.List.route) }
            Self.record("NgrokContracts1.Backends.TunnelGroup.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.TunnelGroup.Create.route) }
            Self.record("NgrokContracts1.Backends.TunnelGroup.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.TunnelGroup.Get.route) }
            Self.record("NgrokContracts1.Backends.TunnelGroup.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.TunnelGroup.Update.route) }
            Self.record("NgrokContracts1.Backends.TunnelGroup.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.TunnelGroup.Delete.route) }
            Self.record("NgrokContracts1.Backends.Weighted.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Weighted.List.route) }
            Self.record("NgrokContracts1.Backends.Weighted.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Weighted.Create.route) }
            Self.record("NgrokContracts1.Backends.Weighted.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Weighted.Get.route) }
            Self.record("NgrokContracts1.Backends.Weighted.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Weighted.Update.route) }
            Self.record("NgrokContracts1.Backends.Weighted.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.Backends.Weighted.Delete.route) }
            Self.record("NgrokContracts1.BotUsers.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.BotUsers.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("NgrokContracts1.BotUsers.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.BotUsers.Create.route) }
            Self.record("NgrokContracts1.BotUsers.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.BotUsers.Get.route) }
            Self.record("NgrokContracts1.BotUsers.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.BotUsers.Update.route) }
            Self.record("NgrokContracts1.BotUsers.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.BotUsers.Delete.route) }
            Self.record("NgrokContracts1.CertificateAuthorities.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.CertificateAuthorities.List.route) }
            Self.record("NgrokContracts1.CertificateAuthorities.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.CertificateAuthorities.Create.route) }
            Self.record("NgrokContracts1.CertificateAuthorities.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.CertificateAuthorities.Get.route) }
            Self.record("NgrokContracts1.CertificateAuthorities.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.CertificateAuthorities.Update.route) }
            Self.record("NgrokContracts1.CertificateAuthorities.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.CertificateAuthorities.Delete.route) }
            Self.record("NgrokContracts1.Credentials.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.Credentials.List.route) }
            Self.record("NgrokContracts1.Credentials.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.Credentials.Create.route) }
            Self.record("NgrokContracts1.Credentials.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.Credentials.Get.route) }
            Self.record("NgrokContracts1.Credentials.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.Credentials.Update.route) }
            Self.record("NgrokContracts1.Credentials.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.Credentials.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Backend.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Backend.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Backend.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Backend.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Backend.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Backend.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Compression.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Compression.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Compression.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Compression.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Compression.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Compression.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.IpRestriction.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.IpRestriction.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.IpRestriction.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.IpRestriction.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.IpRestriction.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.IpRestriction.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Oauth.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Oauth.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Oauth.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Oauth.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Oauth.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Oauth.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Oidc.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Oidc.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Oidc.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Oidc.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Oidc.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Oidc.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.RequestHeaders.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.RequestHeaders.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.RequestHeaders.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.RequestHeaders.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.RequestHeaders.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.RequestHeaders.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Saml.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Saml.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Saml.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Saml.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Saml.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Saml.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.TrafficPolicy.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.TrafficPolicy.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.TrafficPolicy.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.TrafficPolicy.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.TrafficPolicy.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.TrafficPolicy.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Replace.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.WebhookVerification.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.WebhookVerification.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.WebhookVerification.Replace.route", expected: 4) {
                Benchmark.consume(NgrokContracts1.Edges.Https.Routes.WebhookVerification.Replace.route)
            }
            Self.record("NgrokContracts1.Edges.Https.Routes.WebhookVerification.Delete.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.WebhookVerification.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter.Get.route", expected: 4) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter.Replace.route", expected: 4) {
                Benchmark.consume(NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter.Replace.route)
            }
            Self.record("NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter.Delete.route", expected: 4) {
                Benchmark.consume(NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter.Delete.route)
            }
            Self.record("NgrokContracts1.Edges.Https.Routes.Create.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Create.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Update.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Update.route) }
            Self.record("NgrokContracts1.Edges.Https.Routes.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Https.Routes.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.MutualTls.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Https.MutualTls.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.MutualTls.Replace.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Https.MutualTls.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.MutualTls.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Https.MutualTls.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.TlsTermination.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Https.TlsTermination.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.TlsTermination.Replace.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Https.TlsTermination.Replace.route) }
            Self.record("NgrokContracts1.Edges.Https.TlsTermination.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Https.TlsTermination.Delete.route) }
            Self.record("NgrokContracts1.Edges.Https.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Https.List.route) }
            Self.record("NgrokContracts1.Edges.Https.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Https.Create.route) }
            Self.record("NgrokContracts1.Edges.Https.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Https.Get.route) }
            Self.record("NgrokContracts1.Edges.Https.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Https.Update.route) }
            Self.record("NgrokContracts1.Edges.Https.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Https.Delete.route) }
            Self.record("NgrokContracts1.Edges.Tcp.Backend.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tcp.Backend.Get.route) }
            Self.record("NgrokContracts1.Edges.Tcp.Backend.Replace.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tcp.Backend.Replace.route) }
            Self.record("NgrokContracts1.Edges.Tcp.Backend.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tcp.Backend.Delete.route) }
            Self.record("NgrokContracts1.Edges.Tcp.IpRestriction.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tcp.IpRestriction.Get.route) }
            Self.record("NgrokContracts1.Edges.Tcp.IpRestriction.Replace.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tcp.IpRestriction.Replace.route) }
            Self.record("NgrokContracts1.Edges.Tcp.IpRestriction.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tcp.IpRestriction.Delete.route) }
            Self.record("NgrokContracts1.Edges.Tcp.TrafficPolicy.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tcp.TrafficPolicy.Get.route) }
            Self.record("NgrokContracts1.Edges.Tcp.TrafficPolicy.Replace.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tcp.TrafficPolicy.Replace.route) }
            Self.record("NgrokContracts1.Edges.Tcp.TrafficPolicy.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tcp.TrafficPolicy.Delete.route) }
            Self.record("NgrokContracts1.Edges.Tcp.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Tcp.List.route) }
            Self.record("NgrokContracts1.Edges.Tcp.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Tcp.Create.route) }
            Self.record("NgrokContracts1.Edges.Tcp.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Tcp.Get.route) }
            Self.record("NgrokContracts1.Edges.Tcp.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Tcp.Update.route) }
            Self.record("NgrokContracts1.Edges.Tcp.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Tcp.Delete.route) }
            Self.record("NgrokContracts1.Edges.Tls.Backend.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.Backend.Get.route) }
            Self.record("NgrokContracts1.Edges.Tls.Backend.Replace.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.Backend.Replace.route) }
            Self.record("NgrokContracts1.Edges.Tls.Backend.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.Backend.Delete.route) }
            Self.record("NgrokContracts1.Edges.Tls.IpRestriction.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.IpRestriction.Get.route) }
            Self.record("NgrokContracts1.Edges.Tls.IpRestriction.Replace.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.IpRestriction.Replace.route) }
            Self.record("NgrokContracts1.Edges.Tls.IpRestriction.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.IpRestriction.Delete.route) }
            Self.record("NgrokContracts1.Edges.Tls.MutualTls.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.MutualTls.Get.route) }
            Self.record("NgrokContracts1.Edges.Tls.MutualTls.Replace.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.MutualTls.Replace.route) }
            Self.record("NgrokContracts1.Edges.Tls.MutualTls.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.MutualTls.Delete.route) }
            Self.record("NgrokContracts1.Edges.Tls.TlsTermination.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.TlsTermination.Get.route) }
            Self.record("NgrokContracts1.Edges.Tls.TlsTermination.Replace.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.TlsTermination.Replace.route) }
            Self.record("NgrokContracts1.Edges.Tls.TlsTermination.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.TlsTermination.Delete.route) }
            Self.record("NgrokContracts1.Edges.Tls.TrafficPolicy.Get.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.TrafficPolicy.Get.route) }
            Self.record("NgrokContracts1.Edges.Tls.TrafficPolicy.Replace.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.TrafficPolicy.Replace.route) }
            Self.record("NgrokContracts1.Edges.Tls.TrafficPolicy.Delete.route", expected: 3) { Benchmark.consume(NgrokContracts1.Edges.Tls.TrafficPolicy.Delete.route) }
            Self.record("NgrokContracts1.Edges.Tls.List.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Tls.List.route) }
            Self.record("NgrokContracts1.Edges.Tls.Create.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Tls.Create.route) }
            Self.record("NgrokContracts1.Edges.Tls.Get.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Tls.Get.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("NgrokContracts1.Edges.Tls.Update.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Tls.Update.route) }
            Self.record("NgrokContracts1.Edges.Tls.Delete.route", expected: 2) { Benchmark.consume(NgrokContracts1.Edges.Tls.Delete.route) }
        }
    }
#endif
