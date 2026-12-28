# NGINX Reverse Proxy and TLS Infrastructure

**Richard Majek | Self-hosted enterprise-style infrastructure lab | December 2026**

A hands-on Linux infrastructure engineering project demonstrating secure application routing, DNS and HTTPS deployment, automated certificate renewal configuration, access control, network troubleshooting, monitoring, and service recovery validation.

[Professional portfolio](https://richardmajek.com) · [LinkedIn](https://www.linkedin.com/in/richardmajek) · [Zabbix monitoring project](https://github.com/Richard-Majek/zabbix-infrastructure-monitoring)

## Project at a glance

| Area | Implemented design |
|---|---|
| Platform | Red Hat Enterprise Linux 8.10; VMware ESXi lab |
| Gateway | NGINX, upgraded from the historical 1.14 baseline to 1.24 |
| Routing | Name-based virtual hosts for a public Apache portfolio and restricted administrative services |
| DNS | GoDaddy DNS; apex A record and www CNAME for the portfolio |
| TLS | Let's Encrypt certificates; Certbot; HTTP-01 webroot renewal configuration |
| Network security | IPv4 TCP ingress for HTTP/HTTPS, restricted administrative routes, firewalld and SELinux enforcing |
| Observability | Zabbix agent, loopback-only NGINX status, HTTPS scenarios and certificate expiry checks |
| Deployment | GitLab/Jenkins staging pipeline and controlled production promotion to Apache (separate case study) |

This repository documents the December 2026 lab implementation. The versions and settings recorded here are historical; they are not an instruction to deploy the same versions in production.

## Architecture

```mermaid
flowchart TD
  C["Public visitors"] --> D["Public DNS and gateway"]
  D -->|TCP 80 / 443| N["NGINX - TLS termination"]
  L["Authorized lab clients"] --> N
  N -->|Private HTTP| P["Apache portfolio backend"]
  N -->|Restricted access| A["Administrative applications"]
  N -->|Static HTTP challenge| W["Dedicated ACME webroot"]
  Z["Zabbix monitoring"] -->|Agent and HTTPS checks| N
  T["Certbot renewal timer"] --> W
  T -->|Validate then reload| N
```

NGINX terminates client-facing TLS; upstream HTTP stays inside the lab. Only the public portfolio is intended for unrestricted visitor access. The administrative applications are grouped and deliberately not linked or identified by their live endpoints.

## Implementation highlights

- Recovered RHEL repository access, patched the gateway and upgraded NGINX.
- Validated name-based proxy routes for the portfolio, monitoring and CI/CD services.
- Configured restricted administrative routes, firewall rules, protected content handling and SELinux enforcement.
- Published the new Apache portfolio through dedicated NGINX HTTPS routing, DNS cutover and controlled TCP forwarding.
- Diagnosed internal versus external access using DNS, HTTP/TLS checks, packet capture and genuine cellular connectivity.
- Moved five certificate lineages to Certbot HTTP-01 webroot renewal using a shared, dedicated challenge location.
- Preserved existing live certificates during individual CA staging simulations; reused a systemd timer and syntax-gated reload hook.
- Integrated gateway health, service availability and certificate monitoring with Zabbix.

## Recorded validation

| Check | Observed outcome |
|---|---|
| Initial NGINX maintenance | Syntax validation passed; services active; SELinux enforcing |
| Original Zabbix integration | 3 hosts available; NGINX status available locally, restricted from LAN |
| Earlier HTTPS scenarios | NGINX HTTP 200, 34.84 ms; Zabbix HTTP 200, 156.14 ms |
| Certificate renewal configuration | 5/5 individual CA staging simulations succeeded |
| Existing certificate integrity | Fingerprints unchanged for all five lineages |
| External public portfolio | Apex and www returned HTTP 200 |
| External administrative access | Four administrative routes returned 403 at the recorded cellular checks |
| Production publication | Website v1.1 / Jenkins Build #5, manually promoted after staging review |
| Legacy hosting retirement | GitHub Pages unpublished; apex and www still returned HTTP 200 through NGINX |
| Earlier integrated backup checkpoint | 3/3 archive/dump integrity checks passed |

These are recorded point-in-time lab observations rather than production availability guarantees. The first actual scheduled certificate renewal and post-renewal reload had not yet been observed at project closure.

## Explore the project

- [Architecture and traffic flows](architecture/README.md)
- [Implementation and troubleshooting](documentation/implementation.md)
- [TLS lifecycle and renewal](documentation/tls-renewal.md)
- [Network boundaries and access validation](documentation/network-and-security.md)
- [Validation evidence and limitations](documentation/validation.md)
- [Sanitized configuration excerpts](configurations/README.md)
- [Read-only gateway diagnostic example](scripts/README.md)
- [Screenshot publication checklist](screenshots/README.md)

## Security and scope

The private technical runbooks and actual server configurations remain authoritative. This case study excludes live management endpoints, private addresses and network identifiers, credentials, private keys, unredacted logs, raw firewall rules and backup archives. Configuration excerpts are illustrative, and the included diagnostic script is newly prepared rather than a copy of a deployed script. No public administrative access is needed to demonstrate this project.
