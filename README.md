# ngrok-api

An unofficial interface for the ngrok API. Not affiliated with or endorsed by ngrok.

The ngrok API as Swift types and calls, generated from ngrok's own description. Unofficial.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/ngrok-api", branch: "main")`
- `.product(name: "Ngrok", package: "ngrok-api")`
- `.product(name: "Ngrok HTTP Client", package: "ngrok-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Ngrok Test Support", package: "ngrok-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Ngrok` (library)
- `Ngrok HTTP Client` (library)
- `Ngrok Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Ngrok

- `Ngrok.API` (typealias)
- `Ngrok.Key` (struct)
- `Ngrok.Path` (struct)
- `Ngrok.Path.AbuseReports` (struct)
- `Ngrok.Path.AbuseReports.Item` (struct)
- `Ngrok.Path.AccessTokens` (struct)
- `Ngrok.Path.AccessTokens.Item` (struct)
- `Ngrok.Path.AgentIngresses` (struct)
- `Ngrok.Path.AgentIngresses.Item` (struct)
- `Ngrok.Path.ApiKeys` (struct)
- `Ngrok.Path.ApiKeys.Item` (struct)
- `Ngrok.Path.App` (struct)
- `Ngrok.Path.App.Sessions` (struct)
- `Ngrok.Path.App.Sessions.Item` (struct)
- `Ngrok.Path.App.Users` (struct)
- `Ngrok.Path.App.Users.Item` (struct)
- `Ngrok.Path.Backends` (struct)
- `Ngrok.Path.Backends.Failover` (struct)
- `Ngrok.Path.Backends.Failover.Item` (struct)
- `Ngrok.Path.Backends.HttpResponse` (struct)
- `Ngrok.Path.Backends.HttpResponse.Item` (struct)
- `Ngrok.Path.Backends.Static` (struct)
- `Ngrok.Path.Backends.Static.Item` (struct)
- `Ngrok.Path.Backends.TunnelGroup` (struct)
- `Ngrok.Path.Backends.TunnelGroup.Item` (struct)
- `Ngrok.Path.Backends.Weighted` (struct)
- `Ngrok.Path.Backends.Weighted.Item` (struct)
- `Ngrok.Path.BotUsers` (struct)
- `Ngrok.Path.BotUsers.Item` (struct)
- `Ngrok.Path.CertificateAuthorities` (struct)
- `Ngrok.Path.CertificateAuthorities.Item` (struct)
- `Ngrok.Path.Credentials` (struct)
- `Ngrok.Path.Credentials.Item` (struct)
- `Ngrok.Path.Edges` (struct)
- `Ngrok.Path.Edges.Https` (struct)
- `Ngrok.Path.Edges.Https.Item` (struct)
- `Ngrok.Path.Edges.Https.Item.MutualTls` (struct)
- `Ngrok.Path.Edges.Https.Item.TlsTermination` (struct)
- `Ngrok.Path.Edges.HttpsStep` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.Backend` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.CircuitBreaker` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.Compression` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.IpRestriction` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.Oauth` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.Oidc` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.RequestHeaders` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.ResponseHeaders` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.Saml` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.TrafficPolicy` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.UserAgentFilter` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.WebhookVerification` (struct)
- `Ngrok.Path.Edges.HttpsStep.Routes.Item.WebsocketTcpConverter` (struct)
- `Ngrok.Path.Edges.Tcp` (struct)
- `Ngrok.Path.Edges.Tcp.Item` (struct)
- `Ngrok.Path.Edges.Tcp.Item.Backend` (struct)
- `Ngrok.Path.Edges.Tcp.Item.IpRestriction` (struct)
- `Ngrok.Path.Edges.Tcp.Item.TrafficPolicy` (struct)
- `Ngrok.Path.Edges.Tls` (struct)
- `Ngrok.Path.Edges.Tls.Item` (struct)
- `Ngrok.Path.Edges.Tls.Item.Backend` (struct)
- `Ngrok.Path.Edges.Tls.Item.IpRestriction` (struct)
- `Ngrok.Path.Edges.Tls.Item.MutualTls` (struct)
- `Ngrok.Path.Edges.Tls.Item.TlsTermination` (struct)
- `Ngrok.Path.Edges.Tls.Item.TrafficPolicy` (struct)
- `Ngrok.Path.Endpoints` (struct)
- `Ngrok.Path.Endpoints.Item` (struct)
- `Ngrok.Path.EventDestinations` (struct)
- `Ngrok.Path.EventDestinations.Item` (struct)
- `Ngrok.Path.EventSubscriptions` (struct)
- `Ngrok.Path.EventSubscriptions.Item` (struct)
- `Ngrok.Path.EventSubscriptionsStep` (struct)
- `Ngrok.Path.EventSubscriptionsStep.Sources` (struct)
- `Ngrok.Path.EventSubscriptionsStep.SourcesStep` (struct)
- `Ngrok.Path.IpPolicies` (struct)
- `Ngrok.Path.IpPolicies.Item` (struct)
- `Ngrok.Path.IpPolicyRules` (struct)
- `Ngrok.Path.IpPolicyRules.Item` (struct)
- `Ngrok.Path.IpRestrictions` (struct)
- `Ngrok.Path.IpRestrictions.Item` (struct)
- `Ngrok.Path.ReservedAddrs` (struct)
- `Ngrok.Path.ReservedAddrs.Item` (struct)
- `Ngrok.Path.ReservedDomains` (struct)
- `Ngrok.Path.ReservedDomains.Item` (struct)
- `Ngrok.Path.ReservedDomains.Item.Certificate` (struct)
- `Ngrok.Path.ReservedDomains.Item.CertificateManagementPolicy` (struct)
- `Ngrok.Path.ServiceUsers` (struct)
- `Ngrok.Path.ServiceUsers.Item` (struct)
- `Ngrok.Path.SshCertificateAuthorities` (struct)
- `Ngrok.Path.SshCertificateAuthorities.Item` (struct)
- `Ngrok.Path.SshCredentials` (struct)
- `Ngrok.Path.SshCredentials.Item` (struct)
- `Ngrok.Path.SshHostCertificates` (struct)
- `Ngrok.Path.SshHostCertificates.Item` (struct)
- `Ngrok.Path.SshUserCertificates` (struct)
- `Ngrok.Path.SshUserCertificates.Item` (struct)
- `Ngrok.Path.TlsCertificates` (struct)
- `Ngrok.Path.TlsCertificates.Item` (struct)
- `Ngrok.Path.TunnelSessions` (struct)
- `Ngrok.Path.TunnelSessions.Item` (struct)
- `Ngrok.Path.Tunnels` (struct)
- `Ngrok.Path.Tunnels.Item` (struct)
- `Ngrok.Path.VaultSecrets` (struct)
- `Ngrok.Path.VaultSecrets.Item` (struct)
- `Ngrok.Path.Vaults` (struct)
- `Ngrok.Path.Vaults.Item` (struct)
- `Ngrok.Path.Vaults.Item.Secrets` (struct)
- `NgrokContracts` (enum)
- `NgrokContracts.API` (struct)
- `NgrokContracts.API.AbuseReports` (typealias)
- `NgrokContracts.API.AccessTokens` (typealias)
- `NgrokContracts.API.AgentIngresses` (typealias)
- `NgrokContracts.API.ApiKeys` (typealias)
- `NgrokContracts.API.App` (typealias)
- `NgrokContracts.API.Backends` (typealias)
- `NgrokContracts.API.BotUsers` (typealias)
- `NgrokContracts.API.CertificateAuthorities` (typealias)
- `NgrokContracts.API.Credentials` (typealias)
- `NgrokContracts.API.Edges` (typealias)
- `NgrokContracts.API.Endpoints` (typealias)
- `NgrokContracts.API.EventDestinations` (typealias)
- `NgrokContracts.API.EventSubscriptions` (typealias)
- `NgrokContracts.API.Interface` (protocol)
- `NgrokContracts.API.IpPolicies` (typealias)
- `NgrokContracts.API.IpPolicyRules` (typealias)
- `NgrokContracts.API.IpRestrictions` (typealias)
- `NgrokContracts.API.ReservedAddrs` (typealias)
- `NgrokContracts.API.ReservedDomains` (typealias)
- `NgrokContracts.API.ServiceUsers` (typealias)
- `NgrokContracts.API.SshCertificateAuthorities` (typealias)
- `NgrokContracts.API.SshCredentials` (typealias)
- `NgrokContracts.API.SshHostCertificates` (typealias)
- `NgrokContracts.API.SshUserCertificates` (typealias)
- `NgrokContracts.API.TlsCertificates` (typealias)
- `NgrokContracts.API.TunnelSessions` (typealias)
- `NgrokContracts.API.Tunnels` (typealias)
- `NgrokContracts.API.VaultSecrets` (typealias)
- `NgrokContracts.API.Vaults` (typealias)

### Ngrok_Contracts_1

- `NgrokContracts1` (enum)
- `NgrokContracts1.AbuseReports` (struct)
- `NgrokContracts1.AbuseReports.Interface` (protocol)
- `NgrokContracts1.AbuseReports.Request` (enum)
- `NgrokContracts1.AbuseReports.Request.Create` (struct)
- `NgrokContracts1.AccessTokens` (struct)
- `NgrokContracts1.AccessTokens.Interface` (protocol)
- `NgrokContracts1.AccessTokens.Request` (enum)
- `NgrokContracts1.AccessTokens.Request.Create` (struct)
- `NgrokContracts1.AccessTokens.Request.ListQuery` (struct)
- `NgrokContracts1.AccessTokens.Request.Revoke` (struct)
- `NgrokContracts1.AccessTokens.Request.Update` (struct)
- `NgrokContracts1.AgentIngresses` (struct)
- `NgrokContracts1.AgentIngresses.Interface` (protocol)
- `NgrokContracts1.AgentIngresses.Request` (enum)
- `NgrokContracts1.AgentIngresses.Request.Create` (struct)
- `NgrokContracts1.AgentIngresses.Request.ListQuery` (struct)
- `NgrokContracts1.AgentIngresses.Request.Update` (struct)
- `NgrokContracts1.ApiKeys` (struct)
- `NgrokContracts1.ApiKeys.Interface` (protocol)
- `NgrokContracts1.ApiKeys.Request` (enum)
- `NgrokContracts1.ApiKeys.Request.Create` (struct)
- `NgrokContracts1.ApiKeys.Request.ListQuery` (struct)
- `NgrokContracts1.ApiKeys.Request.Update` (struct)
- `NgrokContracts1.App` (struct)
- `NgrokContracts1.App.Interface` (protocol)
- `NgrokContracts1.App.Sessions` (struct)
- `NgrokContracts1.App.Sessions.Interface` (protocol)
- `NgrokContracts1.App.Sessions.Request` (enum)
- `NgrokContracts1.App.Sessions.Request.ListQuery` (struct)
- `NgrokContracts1.App.Users` (struct)
- `NgrokContracts1.App.Users.Interface` (protocol)
- `NgrokContracts1.App.Users.Request` (enum)
- `NgrokContracts1.App.Users.Request.ListQuery` (struct)
- `NgrokContracts1.Backends` (struct)
- `NgrokContracts1.Backends.Failover` (struct)
- `NgrokContracts1.Backends.Failover.Interface` (protocol)
- `NgrokContracts1.Backends.Failover.Request` (enum)
- `NgrokContracts1.Backends.Failover.Request.Create` (struct)
- `NgrokContracts1.Backends.Failover.Request.ListQuery` (struct)
- `NgrokContracts1.Backends.Failover.Request.Update` (struct)
- `NgrokContracts1.Backends.HttpResponse` (struct)
- `NgrokContracts1.Backends.HttpResponse.Interface` (protocol)
- `NgrokContracts1.Backends.HttpResponse.Request` (enum)
- `NgrokContracts1.Backends.HttpResponse.Request.Create` (struct)
- `NgrokContracts1.Backends.HttpResponse.Request.ListQuery` (struct)
- `NgrokContracts1.Backends.HttpResponse.Request.Update` (struct)
- `NgrokContracts1.Backends.Interface` (protocol)
- `NgrokContracts1.Backends.Static` (struct)
- `NgrokContracts1.Backends.Static.Interface` (protocol)
- `NgrokContracts1.Backends.Static.Request` (enum)
- `NgrokContracts1.Backends.Static.Request.Create` (struct)
- `NgrokContracts1.Backends.Static.Request.ListQuery` (struct)
- `NgrokContracts1.Backends.Static.Request.Update` (struct)
- `NgrokContracts1.Backends.TunnelGroup` (struct)
- `NgrokContracts1.Backends.TunnelGroup.Interface` (protocol)
- `NgrokContracts1.Backends.TunnelGroup.Request` (enum)
- `NgrokContracts1.Backends.TunnelGroup.Request.Create` (struct)
- `NgrokContracts1.Backends.TunnelGroup.Request.ListQuery` (struct)
- `NgrokContracts1.Backends.TunnelGroup.Request.Update` (struct)
- `NgrokContracts1.Backends.Weighted` (struct)
- `NgrokContracts1.Backends.Weighted.Interface` (protocol)
- `NgrokContracts1.Backends.Weighted.Request` (enum)
- `NgrokContracts1.Backends.Weighted.Request.Create` (struct)
- `NgrokContracts1.Backends.Weighted.Request.ListQuery` (struct)
- `NgrokContracts1.Backends.Weighted.Request.Update` (struct)
- `NgrokContracts1.BotUsers` (struct)
- `NgrokContracts1.BotUsers.Interface` (protocol)
- `NgrokContracts1.BotUsers.Request` (enum)
- `NgrokContracts1.BotUsers.Request.Create` (struct)
- `NgrokContracts1.BotUsers.Request.ListQuery` (struct)
- `NgrokContracts1.BotUsers.Request.Update` (struct)
- `NgrokContracts1.CertificateAuthorities` (struct)
- `NgrokContracts1.CertificateAuthorities.Interface` (protocol)
- `NgrokContracts1.CertificateAuthorities.Request` (enum)
- `NgrokContracts1.CertificateAuthorities.Request.Create` (struct)
- `NgrokContracts1.CertificateAuthorities.Request.ListQuery` (struct)
- `NgrokContracts1.CertificateAuthorities.Request.Update` (struct)
- `NgrokContracts1.Credentials` (struct)
- `NgrokContracts1.Credentials.Interface` (protocol)
- `NgrokContracts1.Credentials.Request` (enum)
- `NgrokContracts1.Credentials.Request.Create` (struct)
- `NgrokContracts1.Credentials.Request.ListQuery` (struct)
- `NgrokContracts1.Credentials.Request.Update` (struct)
- `NgrokContracts1.Edges` (struct)
- `NgrokContracts1.Edges.Https` (struct)
- `NgrokContracts1.Edges.Https.Interface` (protocol)
- `NgrokContracts1.Edges.Https.MutualTls` (struct)
- `NgrokContracts1.Edges.Https.MutualTls.Interface` (protocol)
- `NgrokContracts1.Edges.Https.MutualTls.Request` (enum)
- `NgrokContracts1.Edges.Https.MutualTls.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Request` (enum)
- `NgrokContracts1.Edges.Https.Request.Create` (struct)
- `NgrokContracts1.Edges.Https.Request.ListQuery` (struct)
- `NgrokContracts1.Edges.Https.Request.Update` (struct)
- `NgrokContracts1.Edges.Https.Routes` (struct)
- `NgrokContracts1.Edges.Https.Routes.Backend` (struct)
- `NgrokContracts1.Edges.Https.Routes.Backend.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.Backend.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.Backend.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.CircuitBreaker` (struct)
- `NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.CircuitBreaker.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.Compression` (struct)
- `NgrokContracts1.Edges.Https.Routes.Compression.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.Compression.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.Compression.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.IpRestriction` (struct)
- `NgrokContracts1.Edges.Https.Routes.IpRestriction.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.IpRestriction.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.IpRestriction.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.Oauth` (struct)
- `NgrokContracts1.Edges.Https.Routes.Oauth.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.Oauth.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.Oauth.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.Oidc` (struct)
- `NgrokContracts1.Edges.Https.Routes.Oidc.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.Oidc.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.Oidc.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.Request.Create` (struct)
- `NgrokContracts1.Edges.Https.Routes.Request.Update` (struct)
- `NgrokContracts1.Edges.Https.Routes.RequestHeaders` (struct)
- `NgrokContracts1.Edges.Https.Routes.RequestHeaders.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.RequestHeaders.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.RequestHeaders.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.ResponseHeaders` (struct)
- `NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.ResponseHeaders.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.Saml` (struct)
- `NgrokContracts1.Edges.Https.Routes.Saml.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.Saml.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.Saml.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.TrafficPolicy` (struct)
- `NgrokContracts1.Edges.Https.Routes.TrafficPolicy.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.TrafficPolicy.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.TrafficPolicy.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.UserAgentFilter` (struct)
- `NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.UserAgentFilter.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.WebhookVerification` (struct)
- `NgrokContracts1.Edges.Https.Routes.WebhookVerification.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.WebhookVerification.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.WebhookVerification.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter` (struct)
- `NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter.Interface` (protocol)
- `NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter.Request` (enum)
- `NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter.Request.Replace` (struct)
- `NgrokContracts1.Edges.Https.TlsTermination` (struct)
- `NgrokContracts1.Edges.Https.TlsTermination.Interface` (protocol)
- `NgrokContracts1.Edges.Https.TlsTermination.Request` (enum)
- `NgrokContracts1.Edges.Https.TlsTermination.Request.Replace` (struct)
- `NgrokContracts1.Edges.Interface` (protocol)
- `NgrokContracts1.Edges.Tcp` (struct)
- `NgrokContracts1.Edges.Tcp.Backend` (struct)
- `NgrokContracts1.Edges.Tcp.Backend.Interface` (protocol)
- `NgrokContracts1.Edges.Tcp.Backend.Request` (enum)
- `NgrokContracts1.Edges.Tcp.Backend.Request.Replace` (struct)
- `NgrokContracts1.Edges.Tcp.Interface` (protocol)
- `NgrokContracts1.Edges.Tcp.IpRestriction` (struct)
- `NgrokContracts1.Edges.Tcp.IpRestriction.Interface` (protocol)
- `NgrokContracts1.Edges.Tcp.IpRestriction.Request` (enum)
- `NgrokContracts1.Edges.Tcp.IpRestriction.Request.Replace` (struct)
- `NgrokContracts1.Edges.Tcp.Request` (enum)
- `NgrokContracts1.Edges.Tcp.Request.Create` (struct)
- `NgrokContracts1.Edges.Tcp.Request.ListQuery` (struct)
- `NgrokContracts1.Edges.Tcp.Request.Update` (struct)
- `NgrokContracts1.Edges.Tcp.TrafficPolicy` (struct)
- `NgrokContracts1.Edges.Tcp.TrafficPolicy.Interface` (protocol)
- `NgrokContracts1.Edges.Tcp.TrafficPolicy.Request` (enum)
- `NgrokContracts1.Edges.Tcp.TrafficPolicy.Request.Replace` (struct)
- `NgrokContracts1.Edges.Tls` (struct)
- `NgrokContracts1.Edges.Tls.Backend` (struct)
- `NgrokContracts1.Edges.Tls.Backend.Interface` (protocol)
- `NgrokContracts1.Edges.Tls.Backend.Request` (enum)
- `NgrokContracts1.Edges.Tls.Backend.Request.Replace` (struct)
- `NgrokContracts1.Edges.Tls.Interface` (protocol)
- `NgrokContracts1.Edges.Tls.IpRestriction` (struct)
- `NgrokContracts1.Edges.Tls.IpRestriction.Interface` (protocol)
- `NgrokContracts1.Edges.Tls.IpRestriction.Request` (enum)
- `NgrokContracts1.Edges.Tls.IpRestriction.Request.Replace` (struct)
- `NgrokContracts1.Edges.Tls.MutualTls` (struct)
- `NgrokContracts1.Edges.Tls.MutualTls.Interface` (protocol)
- `NgrokContracts1.Edges.Tls.MutualTls.Request` (enum)
- `NgrokContracts1.Edges.Tls.MutualTls.Request.Replace` (struct)
- `NgrokContracts1.Edges.Tls.Request` (enum)
- `NgrokContracts1.Edges.Tls.Request.Create` (struct)
- `NgrokContracts1.Edges.Tls.Request.ListQuery` (struct)
- `NgrokContracts1.Edges.Tls.Request.Update` (struct)
- `NgrokContracts1.Edges.Tls.TlsTermination` (struct)
- `NgrokContracts1.Edges.Tls.TlsTermination.Interface` (protocol)
- `NgrokContracts1.Edges.Tls.TlsTermination.Request` (enum)
- `NgrokContracts1.Edges.Tls.TlsTermination.Request.Replace` (struct)
- `NgrokContracts1.Edges.Tls.TrafficPolicy` (struct)
- `NgrokContracts1.Edges.Tls.TrafficPolicy.Interface` (protocol)
- `NgrokContracts1.Edges.Tls.TrafficPolicy.Request` (enum)
- `NgrokContracts1.Edges.Tls.TrafficPolicy.Request.Replace` (struct)

### Ngrok_Contracts_2

- `NgrokContracts2` (enum)
- `NgrokContracts2.Endpoints` (struct)
- `NgrokContracts2.Endpoints.Interface` (protocol)
- `NgrokContracts2.Endpoints.Request` (enum)
- `NgrokContracts2.Endpoints.Request.Create` (struct)
- `NgrokContracts2.Endpoints.Request.ListQuery` (struct)
- `NgrokContracts2.Endpoints.Request.Update` (struct)
- `NgrokContracts2.EventDestinations` (struct)
- `NgrokContracts2.EventDestinations.Interface` (protocol)
- `NgrokContracts2.EventDestinations.Request` (enum)
- `NgrokContracts2.EventDestinations.Request.Create` (struct)
- `NgrokContracts2.EventDestinations.Request.ListQuery` (struct)
- `NgrokContracts2.EventDestinations.Request.Update` (struct)
- `NgrokContracts2.EventSubscriptions` (struct)
- `NgrokContracts2.EventSubscriptions.Interface` (protocol)
- `NgrokContracts2.EventSubscriptions.Request` (enum)
- `NgrokContracts2.EventSubscriptions.Request.Create` (struct)
- `NgrokContracts2.EventSubscriptions.Request.ListQuery` (struct)
- `NgrokContracts2.EventSubscriptions.Request.Update` (struct)
- `NgrokContracts2.EventSubscriptions.Sources` (struct)
- `NgrokContracts2.EventSubscriptions.Sources.Interface` (protocol)
- `NgrokContracts2.EventSubscriptions.Sources.Request` (enum)
- `NgrokContracts2.EventSubscriptions.Sources.Request.Create` (struct)
- `NgrokContracts2.EventSubscriptions.Sources.Request.Update` (struct)
- `NgrokContracts2.IpPolicies` (struct)
- `NgrokContracts2.IpPolicies.Interface` (protocol)
- `NgrokContracts2.IpPolicies.Request` (enum)
- `NgrokContracts2.IpPolicies.Request.Create` (struct)
- `NgrokContracts2.IpPolicies.Request.ListQuery` (struct)
- `NgrokContracts2.IpPolicies.Request.Update` (struct)
- `NgrokContracts2.IpPolicyRules` (struct)
- `NgrokContracts2.IpPolicyRules.Interface` (protocol)
- `NgrokContracts2.IpPolicyRules.Request` (enum)
- `NgrokContracts2.IpPolicyRules.Request.Create` (struct)
- `NgrokContracts2.IpPolicyRules.Request.ListQuery` (struct)
- `NgrokContracts2.IpPolicyRules.Request.Update` (struct)
- `NgrokContracts2.IpRestrictions` (struct)
- `NgrokContracts2.IpRestrictions.Interface` (protocol)
- `NgrokContracts2.IpRestrictions.Request` (enum)
- `NgrokContracts2.IpRestrictions.Request.Create` (struct)
- `NgrokContracts2.IpRestrictions.Request.ListQuery` (struct)
- `NgrokContracts2.IpRestrictions.Request.Update` (struct)
- `NgrokContracts2.ReservedAddrs` (struct)
- `NgrokContracts2.ReservedAddrs.Interface` (protocol)
- `NgrokContracts2.ReservedAddrs.Request` (enum)
- `NgrokContracts2.ReservedAddrs.Request.Create` (struct)
- `NgrokContracts2.ReservedAddrs.Request.ListQuery` (struct)
- `NgrokContracts2.ReservedAddrs.Request.Update` (struct)
- `NgrokContracts2.ReservedDomains` (struct)
- `NgrokContracts2.ReservedDomains.Certificate` (struct)
- `NgrokContracts2.ReservedDomains.Certificate.Interface` (protocol)
- `NgrokContracts2.ReservedDomains.CertificateManagementPolicy` (struct)
- `NgrokContracts2.ReservedDomains.CertificateManagementPolicy.Interface` (protocol)
- `NgrokContracts2.ReservedDomains.Interface` (protocol)
- `NgrokContracts2.ReservedDomains.Request` (enum)
- `NgrokContracts2.ReservedDomains.Request.Create` (struct)
- `NgrokContracts2.ReservedDomains.Request.ListQuery` (struct)
- `NgrokContracts2.ReservedDomains.Request.Update` (struct)
- `NgrokContracts2.ServiceUsers` (struct)
- `NgrokContracts2.ServiceUsers.Interface` (protocol)
- `NgrokContracts2.ServiceUsers.Request` (enum)
- `NgrokContracts2.ServiceUsers.Request.Create` (struct)
- `NgrokContracts2.ServiceUsers.Request.ListQuery` (struct)
- `NgrokContracts2.ServiceUsers.Request.Update` (struct)
- `NgrokContracts2.SshCertificateAuthorities` (struct)
- `NgrokContracts2.SshCertificateAuthorities.Interface` (protocol)
- `NgrokContracts2.SshCertificateAuthorities.Request` (enum)
- `NgrokContracts2.SshCertificateAuthorities.Request.Create` (struct)
- `NgrokContracts2.SshCertificateAuthorities.Request.ListQuery` (struct)
- `NgrokContracts2.SshCertificateAuthorities.Request.Update` (struct)
- `NgrokContracts2.SshCredentials` (struct)
- `NgrokContracts2.SshCredentials.Interface` (protocol)
- `NgrokContracts2.SshCredentials.Request` (enum)
- `NgrokContracts2.SshCredentials.Request.Create` (struct)
- `NgrokContracts2.SshCredentials.Request.ListQuery` (struct)
- `NgrokContracts2.SshCredentials.Request.Update` (struct)
- `NgrokContracts2.SshHostCertificates` (struct)
- `NgrokContracts2.SshHostCertificates.Interface` (protocol)
- `NgrokContracts2.SshHostCertificates.Request` (enum)
- `NgrokContracts2.SshHostCertificates.Request.Create` (struct)
- `NgrokContracts2.SshHostCertificates.Request.ListQuery` (struct)
- `NgrokContracts2.SshHostCertificates.Request.Update` (struct)
- `NgrokContracts2.SshUserCertificates` (struct)
- `NgrokContracts2.SshUserCertificates.Interface` (protocol)
- `NgrokContracts2.SshUserCertificates.Request` (enum)
- `NgrokContracts2.SshUserCertificates.Request.Create` (struct)
- `NgrokContracts2.SshUserCertificates.Request.ListQuery` (struct)
- `NgrokContracts2.SshUserCertificates.Request.Update` (struct)
- `NgrokContracts2.TlsCertificates` (struct)
- `NgrokContracts2.TlsCertificates.Interface` (protocol)
- `NgrokContracts2.TlsCertificates.Request` (enum)
- `NgrokContracts2.TlsCertificates.Request.Create` (struct)
- `NgrokContracts2.TlsCertificates.Request.ListQuery` (struct)
- `NgrokContracts2.TlsCertificates.Request.Update` (struct)
- `NgrokContracts2.TunnelSessions` (struct)
- `NgrokContracts2.TunnelSessions.Interface` (protocol)
- `NgrokContracts2.TunnelSessions.Request` (enum)
- `NgrokContracts2.TunnelSessions.Request.ListQuery` (struct)
- `NgrokContracts2.TunnelSessions.Request.Restart` (struct)
- `NgrokContracts2.TunnelSessions.Request.Stop` (struct)
- `NgrokContracts2.TunnelSessions.Request.Update` (struct)
- `NgrokContracts2.Tunnels` (struct)
- `NgrokContracts2.Tunnels.Interface` (protocol)
- `NgrokContracts2.Tunnels.Request` (enum)
- `NgrokContracts2.Tunnels.Request.ListQuery` (struct)
- `NgrokContracts2.VaultSecrets` (struct)
- `NgrokContracts2.VaultSecrets.Interface` (protocol)
- `NgrokContracts2.VaultSecrets.Request` (enum)
- `NgrokContracts2.VaultSecrets.Request.Create` (struct)
- `NgrokContracts2.VaultSecrets.Request.ListQuery` (struct)
- `NgrokContracts2.VaultSecrets.Request.Update` (struct)
- `NgrokContracts2.Vaults` (struct)
- `NgrokContracts2.Vaults.Interface` (protocol)
- `NgrokContracts2.Vaults.Request` (enum)
- `NgrokContracts2.Vaults.Request.Create` (struct)
- `NgrokContracts2.Vaults.Request.ListQuery` (struct)
- `NgrokContracts2.Vaults.Request.Update` (struct)
- `NgrokContracts2.Vaults.Secrets` (struct)
- `NgrokContracts2.Vaults.Secrets.Interface` (protocol)
- `NgrokContracts2.Vaults.Secrets.Request` (enum)
- `NgrokContracts2.Vaults.Secrets.Request.ListQuery` (struct)

### Ngrok_Test_Support

- `NgrokContracts.API.Laws` (enum)

### Ngrok_Types

- `Ngrok` (enum)
- `Ngrok.APIKey` (struct)
- `Ngrok.APIKeyList` (struct)
- `Ngrok.AWSAuth` (struct)
- `Ngrok.AWSCredentials` (struct)
- `Ngrok.AWSRole` (struct)
- `Ngrok.AbuseReport` (struct)
- `Ngrok.AbuseReportHostname` (struct)
- `Ngrok.AgentIngress` (struct)
- `Ngrok.AgentIngressCertJob` (struct)
- `Ngrok.AgentIngressCertPolicy` (struct)
- `Ngrok.AgentIngressCertStatus` (struct)
- `Ngrok.AgentIngressList` (struct)
- `Ngrok.ApplicationSession` (struct)
- `Ngrok.ApplicationSessionList` (struct)
- `Ngrok.ApplicationUser` (struct)
- `Ngrok.ApplicationUserList` (struct)
- `Ngrok.BotUser` (struct)
- `Ngrok.BotUserList` (struct)
- `Ngrok.BrowserSession` (struct)
- `Ngrok.CertificateAuthority` (struct)
- `Ngrok.CertificateAuthorityList` (struct)
- `Ngrok.Credential` (struct)
- `Ngrok.CredentialList` (struct)
- `Ngrok.Endpoint` (struct)
- `Ngrok.EndpointBackend` (struct)
- `Ngrok.EndpointBackendMutate` (struct)
- `Ngrok.EndpointCircuitBreaker` (struct)
- `Ngrok.EndpointCompression` (struct)
- `Ngrok.EndpointIPPolicy` (struct)
- `Ngrok.EndpointIPPolicyMutate` (struct)
- `Ngrok.EndpointList` (struct)
- `Ngrok.EndpointMutualTLS` (struct)
- `Ngrok.EndpointMutualTLSMutate` (struct)
- `Ngrok.EndpointOAuth` (struct)
- `Ngrok.EndpointOAuthAmazon` (struct)
- `Ngrok.EndpointOAuthFacebook` (struct)
- `Ngrok.EndpointOAuthGitHub` (struct)
- `Ngrok.EndpointOAuthGitLab` (struct)
- `Ngrok.EndpointOAuthGoogle` (struct)
- `Ngrok.EndpointOAuthLinkedIn` (struct)
- `Ngrok.EndpointOAuthMicrosoft` (struct)
- `Ngrok.EndpointOAuthProvider` (struct)
- `Ngrok.EndpointOAuthTwitch` (struct)
- `Ngrok.EndpointOIDC` (struct)
- `Ngrok.EndpointRequestHeaders` (struct)
- `Ngrok.EndpointResponseHeaders` (struct)
- `Ngrok.EndpointSAML` (struct)
- `Ngrok.EndpointSAMLMutate` (struct)
- `Ngrok.EndpointTLSTermination` (struct)
- `Ngrok.EndpointTLSTerminationAtEdge` (struct)
- `Ngrok.EndpointTrafficPolicy` (struct)
- `Ngrok.EndpointUserAgentFilter` (struct)
- `Ngrok.EndpointWebhookValidation` (struct)
- `Ngrok.EndpointWebsocketTCPConverter` (struct)
- `Ngrok.EventDestination` (struct)
- `Ngrok.EventDestinationList` (struct)
- `Ngrok.EventSource` (struct)
- `Ngrok.EventSourceList` (struct)
- `Ngrok.EventSourceReplace` (struct)
- `Ngrok.EventSubscription` (struct)
- `Ngrok.EventSubscriptionList` (struct)
- `Ngrok.EventTarget` (struct)
- `Ngrok.EventTargetAzureLogsIngestion` (struct)
- `Ngrok.EventTargetCloudwatchLogs` (struct)
- `Ngrok.EventTargetDatadog` (struct)
- `Ngrok.EventTargetFirehose` (struct)
- `Ngrok.EventTargetKinesis` (struct)
- `Ngrok.FailoverBackend` (struct)
- `Ngrok.FailoverBackendList` (struct)
- `Ngrok.Failure` (enum)
- `Ngrok.Failure.Explanation` (struct)
- `Ngrok.Failure.Refusal` (struct)
- `Ngrok.Failure.Refusal.Body` (typealias)
- `Ngrok.Failure.Refusal.Buffer` (typealias)
- `Ngrok.Failure.Refusal.Failure` (typealias)
- `Ngrok.Failure.Refusal.Input` (typealias)
- `Ngrok.Failure.Refusal.Output` (typealias)
- `Ngrok.HTTPResponseBackend` (struct)
- `Ngrok.HTTPResponseBackendList` (struct)
- `Ngrok.HTTPSEdge` (struct)
- `Ngrok.HTTPSEdgeList` (struct)
- `Ngrok.HTTPSEdgeRoute` (struct)
- `Ngrok.IPPolicy` (struct)
- `Ngrok.IPPolicyList` (struct)
- `Ngrok.IPPolicyRule` (struct)
- `Ngrok.IPPolicyRuleList` (struct)
- `Ngrok.IPRestriction` (struct)
- `Ngrok.IPRestrictionList` (struct)
- `Ngrok.IdentityProvider` (struct)
- `Ngrok.Location` (struct)
- `Ngrok.PersonalAccessToken` (struct)
- `Ngrok.PersonalAccessTokenList` (struct)
- `Ngrok.Ref` (struct)
- `Ngrok.ReservedAddr` (struct)
- `Ngrok.ReservedAddrList` (struct)
- `Ngrok.ReservedDomain` (struct)
- `Ngrok.ReservedDomainCertJob` (struct)
- `Ngrok.ReservedDomainCertPolicy` (struct)
- `Ngrok.ReservedDomainCertStatus` (struct)
- `Ngrok.ReservedDomainList` (struct)
- `Ngrok.ReservedDomainResolvesToEntry` (struct)
- `Ngrok.SSHCertificateAuthority` (struct)
- `Ngrok.SSHCertificateAuthorityList` (struct)
- `Ngrok.SSHCredential` (struct)
- `Ngrok.SSHCredentialList` (struct)
- `Ngrok.SSHHostCertificate` (struct)
- `Ngrok.SSHHostCertificateList` (struct)
- `Ngrok.SSHUserCertificate` (struct)
- `Ngrok.SSHUserCertificateList` (struct)
- `Ngrok.Secret` (struct)
- `Ngrok.SecretList` (struct)
- `Ngrok.ServiceUser` (struct)
- `Ngrok.ServiceUserList` (struct)
- `Ngrok.StaticBackend` (struct)
- `Ngrok.StaticBackendList` (struct)
- `Ngrok.StaticBackendTLS` (struct)
- `Ngrok.TCPEdge` (struct)
- `Ngrok.TCPEdgeList` (struct)
- `Ngrok.TLSCertificate` (struct)
- `Ngrok.TLSCertificateList` (struct)
- `Ngrok.TLSCertificateSANs` (struct)
- `Ngrok.TLSEdge` (struct)
- `Ngrok.TLSEdgeList` (struct)
- `Ngrok.Tunnel` (struct)
- `Ngrok.TunnelGroupBackend` (struct)
- `Ngrok.TunnelGroupBackendList` (struct)
- `Ngrok.TunnelList` (struct)
- `Ngrok.TunnelSession` (struct)
- `Ngrok.TunnelSessionList` (struct)
- `Ngrok.UserAgent` (struct)
- `Ngrok.Vault` (struct)
- `Ngrok.VaultList` (struct)
- `Ngrok.WeightedBackend` (struct)
- `Ngrok.WeightedBackendList` (struct)

## Operations

### `NgrokContracts1.AbuseReports`

- `create(_:)`: `POST /abuse_reports`
- `get(id:)`: `GET /abuse_reports/{id}`

### `NgrokContracts1.AccessTokens`

- `list(_:)`: `GET /access_tokens`
- `create(_:)`: `POST /access_tokens`
- `get(id:)`: `GET /access_tokens/{id}`
- `update(id:_:)`: `PATCH /access_tokens/{id}`
- `delete(id:)`: `DELETE /access_tokens/{id}`
- `revoke(id:_:)`: `POST /access_tokens/{id}/revoke`

### `NgrokContracts1.AgentIngresses`

- `list(_:)`: `GET /agent_ingresses`
- `create(_:)`: `POST /agent_ingresses`
- `get(id:)`: `GET /agent_ingresses/{id}`
- `update(id:_:)`: `PATCH /agent_ingresses/{id}`
- `delete(id:)`: `DELETE /agent_ingresses/{id}`

### `NgrokContracts1.ApiKeys`

- `list(_:)`: `GET /api_keys`
- `create(_:)`: `POST /api_keys`
- `get(id:)`: `GET /api_keys/{id}`
- `update(id:_:)`: `PATCH /api_keys/{id}`
- `delete(id:)`: `DELETE /api_keys/{id}`

### `NgrokContracts1.App.Sessions`

- `list(_:)`: `GET /app/sessions`
- `get(id:)`: `GET /app/sessions/{id}`
- `delete(id:)`: `DELETE /app/sessions/{id}`

### `NgrokContracts1.App.Users`

- `list(_:)`: `GET /app/users`
- `get(id:)`: `GET /app/users/{id}`
- `delete(id:)`: `DELETE /app/users/{id}`

### `NgrokContracts1.Backends.Failover`

- `list(_:)`: `GET /backends/failover`
- `create(_:)`: `POST /backends/failover`
- `get(id:)`: `GET /backends/failover/{id}`
- `update(id:_:)`: `PATCH /backends/failover/{id}`
- `delete(id:)`: `DELETE /backends/failover/{id}`

### `NgrokContracts1.Backends.HttpResponse`

- `list(_:)`: `GET /backends/http_response`
- `create(_:)`: `POST /backends/http_response`
- `get(id:)`: `GET /backends/http_response/{id}`
- `update(id:_:)`: `PATCH /backends/http_response/{id}`
- `delete(id:)`: `DELETE /backends/http_response/{id}`

### `NgrokContracts1.Backends.Static`

- `list(_:)`: `GET /backends/static`
- `create(_:)`: `POST /backends/static`
- `get(id:)`: `GET /backends/static/{id}`
- `update(id:_:)`: `PATCH /backends/static/{id}`
- `delete(id:)`: `DELETE /backends/static/{id}`

### `NgrokContracts1.Backends.TunnelGroup`

- `list(_:)`: `GET /backends/tunnel_group`
- `create(_:)`: `POST /backends/tunnel_group`
- `get(id:)`: `GET /backends/tunnel_group/{id}`
- `update(id:_:)`: `PATCH /backends/tunnel_group/{id}`
- `delete(id:)`: `DELETE /backends/tunnel_group/{id}`

### `NgrokContracts1.Backends.Weighted`

- `list(_:)`: `GET /backends/weighted`
- `create(_:)`: `POST /backends/weighted`
- `get(id:)`: `GET /backends/weighted/{id}`
- `update(id:_:)`: `PATCH /backends/weighted/{id}`
- `delete(id:)`: `DELETE /backends/weighted/{id}`

### `NgrokContracts1.BotUsers`

- `list(_:)`: `GET /bot_users`
- `create(_:)`: `POST /bot_users`
- `get(id:)`: `GET /bot_users/{id}`
- `update(id:_:)`: `PATCH /bot_users/{id}`
- `delete(id:)`: `DELETE /bot_users/{id}`

### `NgrokContracts1.CertificateAuthorities`

- `list(_:)`: `GET /certificate_authorities`
- `create(_:)`: `POST /certificate_authorities`
- `get(id:)`: `GET /certificate_authorities/{id}`
- `update(id:_:)`: `PATCH /certificate_authorities/{id}`
- `delete(id:)`: `DELETE /certificate_authorities/{id}`

### `NgrokContracts1.Credentials`

- `list(_:)`: `GET /credentials`
- `create(_:)`: `POST /credentials`
- `get(id:)`: `GET /credentials/{id}`
- `update(id:_:)`: `PATCH /credentials/{id}`
- `delete(id:)`: `DELETE /credentials/{id}`

### `NgrokContracts1.Edges.Https`

- `list(_:)`: `GET /edges/https`
- `create(_:)`: `POST /edges/https`
- `get(id:)`: `GET /edges/https/{id}`
- `update(id:_:)`: `PATCH /edges/https/{id}`
- `delete(id:)`: `DELETE /edges/https/{id}`

### `NgrokContracts1.Edges.Https.MutualTls`

- `get(id:)`: `GET /edges/https/{id}/mutual_tls`
- `replace(id:_:)`: `PUT /edges/https/{id}/mutual_tls`
- `delete(id:)`: `DELETE /edges/https/{id}/mutual_tls`

### `NgrokContracts1.Edges.Https.Routes`

- `create(edgeId:_:)`: `POST /edges/https/{edgeId}/routes`
- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}`
- `update(edgeId:id:_:)`: `PATCH /edges/https/{edgeId}/routes/{id}`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}`

### `NgrokContracts1.Edges.Https.Routes.Backend`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/backend`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/backend`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/backend`

### `NgrokContracts1.Edges.Https.Routes.CircuitBreaker`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/circuit_breaker`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/circuit_breaker`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/circuit_breaker`

### `NgrokContracts1.Edges.Https.Routes.Compression`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/compression`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/compression`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/compression`

### `NgrokContracts1.Edges.Https.Routes.IpRestriction`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/ip_restriction`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/ip_restriction`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/ip_restriction`

### `NgrokContracts1.Edges.Https.Routes.Oauth`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/oauth`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/oauth`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/oauth`

### `NgrokContracts1.Edges.Https.Routes.Oidc`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/oidc`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/oidc`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/oidc`

### `NgrokContracts1.Edges.Https.Routes.RequestHeaders`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/request_headers`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/request_headers`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/request_headers`

### `NgrokContracts1.Edges.Https.Routes.ResponseHeaders`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/response_headers`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/response_headers`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/response_headers`

### `NgrokContracts1.Edges.Https.Routes.Saml`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/saml`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/saml`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/saml`

### `NgrokContracts1.Edges.Https.Routes.TrafficPolicy`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/traffic_policy`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/traffic_policy`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/traffic_policy`

### `NgrokContracts1.Edges.Https.Routes.UserAgentFilter`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/user_agent_filter`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/user_agent_filter`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/user_agent_filter`

### `NgrokContracts1.Edges.Https.Routes.WebhookVerification`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/webhook_verification`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/webhook_verification`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/webhook_verification`

### `NgrokContracts1.Edges.Https.Routes.WebsocketTcpConverter`

- `get(edgeId:id:)`: `GET /edges/https/{edgeId}/routes/{id}/websocket_tcp_converter`
- `replace(edgeId:id:_:)`: `PUT /edges/https/{edgeId}/routes/{id}/websocket_tcp_converter`
- `delete(edgeId:id:)`: `DELETE /edges/https/{edgeId}/routes/{id}/websocket_tcp_converter`

### `NgrokContracts1.Edges.Https.TlsTermination`

- `get(id:)`: `GET /edges/https/{id}/tls_termination`
- `replace(id:_:)`: `PUT /edges/https/{id}/tls_termination`
- `delete(id:)`: `DELETE /edges/https/{id}/tls_termination`

### `NgrokContracts1.Edges.Tcp`

- `list(_:)`: `GET /edges/tcp`
- `create(_:)`: `POST /edges/tcp`
- `get(id:)`: `GET /edges/tcp/{id}`
- `update(id:_:)`: `PATCH /edges/tcp/{id}`
- `delete(id:)`: `DELETE /edges/tcp/{id}`

### `NgrokContracts1.Edges.Tcp.Backend`

- `get(id:)`: `GET /edges/tcp/{id}/backend`
- `replace(id:_:)`: `PUT /edges/tcp/{id}/backend`
- `delete(id:)`: `DELETE /edges/tcp/{id}/backend`

### `NgrokContracts1.Edges.Tcp.IpRestriction`

- `get(id:)`: `GET /edges/tcp/{id}/ip_restriction`
- `replace(id:_:)`: `PUT /edges/tcp/{id}/ip_restriction`
- `delete(id:)`: `DELETE /edges/tcp/{id}/ip_restriction`

### `NgrokContracts1.Edges.Tcp.TrafficPolicy`

- `get(id:)`: `GET /edges/tcp/{id}/traffic_policy`
- `replace(id:_:)`: `PUT /edges/tcp/{id}/traffic_policy`
- `delete(id:)`: `DELETE /edges/tcp/{id}/traffic_policy`

### `NgrokContracts1.Edges.Tls`

- `list(_:)`: `GET /edges/tls`
- `create(_:)`: `POST /edges/tls`
- `get(id:)`: `GET /edges/tls/{id}`
- `update(id:_:)`: `PATCH /edges/tls/{id}`
- `delete(id:)`: `DELETE /edges/tls/{id}`

### `NgrokContracts1.Edges.Tls.Backend`

- `get(id:)`: `GET /edges/tls/{id}/backend`
- `replace(id:_:)`: `PUT /edges/tls/{id}/backend`
- `delete(id:)`: `DELETE /edges/tls/{id}/backend`

### `NgrokContracts1.Edges.Tls.IpRestriction`

- `get(id:)`: `GET /edges/tls/{id}/ip_restriction`
- `replace(id:_:)`: `PUT /edges/tls/{id}/ip_restriction`
- `delete(id:)`: `DELETE /edges/tls/{id}/ip_restriction`

### `NgrokContracts1.Edges.Tls.MutualTls`

- `get(id:)`: `GET /edges/tls/{id}/mutual_tls`
- `replace(id:_:)`: `PUT /edges/tls/{id}/mutual_tls`
- `delete(id:)`: `DELETE /edges/tls/{id}/mutual_tls`

### `NgrokContracts1.Edges.Tls.TlsTermination`

- `get(id:)`: `GET /edges/tls/{id}/tls_termination`
- `replace(id:_:)`: `PUT /edges/tls/{id}/tls_termination`
- `delete(id:)`: `DELETE /edges/tls/{id}/tls_termination`

### `NgrokContracts1.Edges.Tls.TrafficPolicy`

- `get(id:)`: `GET /edges/tls/{id}/traffic_policy`
- `replace(id:_:)`: `PUT /edges/tls/{id}/traffic_policy`
- `delete(id:)`: `DELETE /edges/tls/{id}/traffic_policy`

### `NgrokContracts2.Endpoints`

- `list(_:)`: `GET /endpoints`
- `create(_:)`: `POST /endpoints`
- `get(id:)`: `GET /endpoints/{id}`
- `update(id:_:)`: `PATCH /endpoints/{id}`
- `delete(id:)`: `DELETE /endpoints/{id}`

### `NgrokContracts2.EventDestinations`

- `list(_:)`: `GET /event_destinations`
- `create(_:)`: `POST /event_destinations`
- `get(id:)`: `GET /event_destinations/{id}`
- `update(id:_:)`: `PATCH /event_destinations/{id}`
- `delete(id:)`: `DELETE /event_destinations/{id}`

### `NgrokContracts2.EventSubscriptions`

- `list(_:)`: `GET /event_subscriptions`
- `create(_:)`: `POST /event_subscriptions`
- `get(id:)`: `GET /event_subscriptions/{id}`
- `update(id:_:)`: `PATCH /event_subscriptions/{id}`
- `delete(id:)`: `DELETE /event_subscriptions/{id}`

### `NgrokContracts2.EventSubscriptions.Sources`

- `list(subscriptionId:)`: `GET /event_subscriptions/{subscriptionId}/sources`
- `create(subscriptionId:_:)`: `POST /event_subscriptions/{subscriptionId}/sources`
- `get(subscriptionId:type:)`: `GET /event_subscriptions/{subscriptionId}/sources/{type}`
- `update(subscriptionId:type:_:)`: `PATCH /event_subscriptions/{subscriptionId}/sources/{type}`
- `delete(subscriptionId:type:)`: `DELETE /event_subscriptions/{subscriptionId}/sources/{type}`

### `NgrokContracts2.IpPolicies`

- `list(_:)`: `GET /ip_policies`
- `create(_:)`: `POST /ip_policies`
- `get(id:)`: `GET /ip_policies/{id}`
- `update(id:_:)`: `PATCH /ip_policies/{id}`
- `delete(id:)`: `DELETE /ip_policies/{id}`

### `NgrokContracts2.IpPolicyRules`

- `list(_:)`: `GET /ip_policy_rules`
- `create(_:)`: `POST /ip_policy_rules`
- `get(id:)`: `GET /ip_policy_rules/{id}`
- `update(id:_:)`: `PATCH /ip_policy_rules/{id}`
- `delete(id:)`: `DELETE /ip_policy_rules/{id}`

### `NgrokContracts2.IpRestrictions`

- `list(_:)`: `GET /ip_restrictions`
- `create(_:)`: `POST /ip_restrictions`
- `get(id:)`: `GET /ip_restrictions/{id}`
- `update(id:_:)`: `PATCH /ip_restrictions/{id}`
- `delete(id:)`: `DELETE /ip_restrictions/{id}`

### `NgrokContracts2.ReservedAddrs`

- `list(_:)`: `GET /reserved_addrs`
- `create(_:)`: `POST /reserved_addrs`
- `get(id:)`: `GET /reserved_addrs/{id}`
- `update(id:_:)`: `PATCH /reserved_addrs/{id}`
- `delete(id:)`: `DELETE /reserved_addrs/{id}`

### `NgrokContracts2.ReservedDomains`

- `list(_:)`: `GET /reserved_domains`
- `create(_:)`: `POST /reserved_domains`
- `get(id:)`: `GET /reserved_domains/{id}`
- `update(id:_:)`: `PATCH /reserved_domains/{id}`
- `delete(id:)`: `DELETE /reserved_domains/{id}`

### `NgrokContracts2.ReservedDomains.Certificate`

- `delete(id:)`: `DELETE /reserved_domains/{id}/certificate`

### `NgrokContracts2.ReservedDomains.CertificateManagementPolicy`

- `delete(id:)`: `DELETE /reserved_domains/{id}/certificate_management_policy`

### `NgrokContracts2.ServiceUsers`

- `list(_:)`: `GET /service_users`
- `create(_:)`: `POST /service_users`
- `get(id:)`: `GET /service_users/{id}`
- `update(id:_:)`: `PATCH /service_users/{id}`
- `delete(id:)`: `DELETE /service_users/{id}`

### `NgrokContracts2.SshCertificateAuthorities`

- `list(_:)`: `GET /ssh_certificate_authorities`
- `create(_:)`: `POST /ssh_certificate_authorities`
- `get(id:)`: `GET /ssh_certificate_authorities/{id}`
- `update(id:_:)`: `PATCH /ssh_certificate_authorities/{id}`
- `delete(id:)`: `DELETE /ssh_certificate_authorities/{id}`

### `NgrokContracts2.SshCredentials`

- `list(_:)`: `GET /ssh_credentials`
- `create(_:)`: `POST /ssh_credentials`
- `get(id:)`: `GET /ssh_credentials/{id}`
- `update(id:_:)`: `PATCH /ssh_credentials/{id}`
- `delete(id:)`: `DELETE /ssh_credentials/{id}`

### `NgrokContracts2.SshHostCertificates`

- `list(_:)`: `GET /ssh_host_certificates`
- `create(_:)`: `POST /ssh_host_certificates`
- `get(id:)`: `GET /ssh_host_certificates/{id}`
- `update(id:_:)`: `PATCH /ssh_host_certificates/{id}`
- `delete(id:)`: `DELETE /ssh_host_certificates/{id}`

### `NgrokContracts2.SshUserCertificates`

- `list(_:)`: `GET /ssh_user_certificates`
- `create(_:)`: `POST /ssh_user_certificates`
- `get(id:)`: `GET /ssh_user_certificates/{id}`
- `update(id:_:)`: `PATCH /ssh_user_certificates/{id}`
- `delete(id:)`: `DELETE /ssh_user_certificates/{id}`

### `NgrokContracts2.TlsCertificates`

- `list(_:)`: `GET /tls_certificates`
- `create(_:)`: `POST /tls_certificates`
- `get(id:)`: `GET /tls_certificates/{id}`
- `update(id:_:)`: `PATCH /tls_certificates/{id}`
- `delete(id:)`: `DELETE /tls_certificates/{id}`

### `NgrokContracts2.TunnelSessions`

- `list(_:)`: `GET /tunnel_sessions`
- `get(id:)`: `GET /tunnel_sessions/{id}`
- `restart(id:_:)`: `POST /tunnel_sessions/{id}/restart`
- `stop(id:_:)`: `POST /tunnel_sessions/{id}/stop`
- `update(id:_:)`: `POST /tunnel_sessions/{id}/update`

### `NgrokContracts2.Tunnels`

- `list(_:)`: `GET /tunnels`
- `get(id:)`: `GET /tunnels/{id}`

### `NgrokContracts2.VaultSecrets`

- `list(_:)`: `GET /vault_secrets`
- `create(_:)`: `POST /vault_secrets`
- `get(id:)`: `GET /vault_secrets/{id}`
- `update(id:_:)`: `PATCH /vault_secrets/{id}`
- `delete(id:)`: `DELETE /vault_secrets/{id}`

### `NgrokContracts2.Vaults`

- `list(_:)`: `GET /vaults`
- `create(_:)`: `POST /vaults`
- `get(id:)`: `GET /vaults/{id}`
- `update(id:_:)`: `PATCH /vaults/{id}`
- `delete(id:)`: `DELETE /vaults/{id}`

### `NgrokContracts2.Vaults.Secrets`

- `list(id:_:)`: `GET /vaults/{id}/secrets`

## Laws

- `Ngrok.API.Laws.reads(_:)`

## Left out

- What ngrok's client offers and its description does not: the calls for agents and for Kubernetes operators.
- Following pages: a list gives one page; `nextPageUri` holds the address of the next, and `beforeId` of the query asks for it.

## Notice

`Tests/Fixtures/openapi.json` is ngrok's own description, 247 operations, copied unchanged from [ngrok/ngrok-openapi](https://github.com/ngrok/ngrok-openapi/blob/ac00ed32b7f30bdc70eae6a2ed9accc59bbf99da/ngrok.json). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of ngrok, which neither makes nor endorses it.

The generated code follows ngrok's Go client where the description differs from it; `Tests/Fixtures/NOTICE.md` lists where. `swift run --traits Generator "Ngrok Generator" generate` writes the code again, and `coverage` in the place of `generate` lists what is missing.
