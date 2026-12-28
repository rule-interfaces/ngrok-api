# ngrok-api

An unofficial interface for the ngrok API. Not affiliated with or endorsed by ngrok.

The ngrok API as Swift types and calls, generated from ngrok's own description. Unofficial.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/ngrok-api", branch: "main")`
- `.product(name: "Ngrok", package: "ngrok-api")`
- `.product(name: "Ngrok HTTP Client", package: "ngrok-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Ngrok Test Support", package: "ngrok-api")`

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
