# Architecture and traffic flows

## Public access and administrative boundary

```mermaid
flowchart TD
  V["Public visitors"] --> DNS["Public DNS"]
  DNS --> FW["Gateway and ingress controls"]
  FW --> N["NGINX HTTPS gateway"]
  N -->|Public portfolio| P["Protected Apache production release"]
  N -->|Admin route: deny external request| X["HTTP 403 at tested routes"]
  A["Authorized lab clients"] -->|Internal access| N
  N -->|Restricted route| M["Monitoring and CI/CD services"]
```

The gateway separates the public portfolio from administrative applications. Client HTTPS terminates at NGINX; the private application upstreams use HTTP. The ACME challenge location is a narrow public HTTP exception, not an unrestricted administrative login route.

## Delivery and hosting are different flows

```mermaid
flowchart TD
  G["GitLab source control"] --> J["Jenkins validation and packaging"]
  J --> S["Restricted staging deployment"]
  S --> A["Manual review and approval"]
  A --> P["Protected Apache production release"]
  N["NGINX"] -->|Proxy visitor requests| P
```

The website pipeline automatically deploys to staging, not production. The approved artifact is manually promoted. Backend and staging listeners are not intended to be forwarded directly to the internet.

## Certificate lifecycle

```mermaid
flowchart LR
  T["systemd timer"] --> C["Certbot"]
  C --> W["Dedicated ACME webroot"]
  A["Certificate authority"] -->|HTTP-01 validation| W
  A --> C
  C --> H["Deploy hook"]
  H --> V["NGINX syntax check and graceful reload"]
```

The certificate authority's challenge retrieval is independent of administrative HTTPS access. A successful staging simulation does not prove a future live renewal.

## Monitoring

Zabbix receives passive agent metrics from the gateway, queries a local NGINX status endpoint and makes separate HTTPS availability checks. Certificate-expiry monitoring supplements availability checks; notification delivery and live expiry escalation were not proven end to end.
