# Network boundaries and access validation

## Intended exposure

| Role | Access boundary |
|---|---|
| Public portfolio | HTTPS for visitors; HTTP redirects except the ACME challenge |
| Restricted applications | Authorized lab access; external requests denied at tested routes |
| Apache production backend | Private connection from reverse proxy |
| Apache staging | Local preview and restricted authenticated deployment |
| SSH and application listeners | Not intended for direct WAN forwarding |
| NGINX status | Loopback-only |
| Monitoring agent | Restricted monitoring-server source in recorded gateway rules |

Firewalld rules, gateway forwarding, NGINX route controls and SELinux operate at different layers. None is a substitute for the others.

## Public DNS and routing verification

The apex resolved to the intended gateway IPv4 address. The www alias resolved to the apex, and the provided public-resolver queries returned no AAAA answer. The old GitHub Pages deployment still showed its custom domain, but HTTP headers demonstrated the self-hosted NGINX route.

After legacy hosting was unpublished and the old custom-domain association removed, both HTTPS names returned HTTP 200 with matching content length and ETag. This demonstrated continued service at that checkpoint.

Public links in the portfolio point only to the intended public website and project documentation. Administrative tools are not exposed as portfolio demonstrations.

## Security controls and evidence limitations

- NGINX TLS termination plus restricted administrative access; no end-to-end upstream TLS claim.
- SELinux enforcement verified during implementation and post-maintenance checks.
- Narrow ACME challenge exception, without weakening administrative HTTPS routes.
- Loopback-only status endpoint; direct LAN access was denied in the earlier monitoring check.
- External denial checks on four administrative sites were observed from genuine mobile data at website acceptance.
- Network and firewall updates were applied in the actual lab; raw rules, public WAN address, private subnets and NAT details are intentionally omitted.

The reported denial checks are point-in-time results for selected paths, not a comprehensive security assessment. A future public endpoint should have its own approval, access-control and validation plan.
