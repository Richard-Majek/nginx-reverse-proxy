# Implementation and troubleshooting

## Original gateway implementation (December 17–19)

1. Recovered the gateway's RHEL registration and usable package repositories.
2. Patched relevant packages and moved NGINX from the historical 1.14 installation to the 1.24 baseline recorded in the runbook.
3. Diagnosed existing proxy upstreams, removed obsolete or duplicate renewal mechanisms, validated configuration, and restricted access.
4. Preserved SELinux enforcing mode and enabled the required reverse-proxy network-connect policy.
5. Integrated the gateway with Zabbix using a passive agent and a loopback-only status endpoint, then added website and certificate monitoring.
6. Validated local HTTPS routing and issued trusted certificates. Historical DNS-01 simulations passed for four certificate lineages.

## Public portfolio integration (December 24–27)

1. Created a dedicated public portfolio virtual host and pointed it to the protected Apache production backend, retaining the original backend separately.
2. Issued a certificate covering both the apex and www names. Initially used manual DNS validation because inbound public HTTP forwarding was not yet available.
3. Applied a controlled public DNS cutover and forwarded only TCP HTTP/HTTPS from the gateway; retained restricted administrative access and no WAN forwarding for application, staging or SSH ports.
4. Verified post-maintenance/reboot NGINX service health, SELinux state and configuration syntax.
5. Diagnosed external routing and redirect behavior using destination-specific requests, DNS queries, packet capture and genuine cellular testing.
6. Confirmed the later website v1.1 release (Build #5) after staging review and protected manual production promotion.
7. Converted all five certificate lineages to HTTP-01 webroot renewal, preserving the existing certificates; verified five individual CA staging simulations.
8. Retired the older GitHub Pages custom-domain configuration, then verified both public website names still returned HTTP 200 via NGINX.

## Selected troubleshooting cases

| Symptom | Diagnostic approach and resolution | Lesson |
|---|---|---|
| Package updates unavailable | Recovered registration and repository access; verified package state | Diagnose package source before upgrading |
| Upstream or proxy response unexpected | Compared virtual-host selection, upstream reachability and backend status | TLS success alone does not prove backend health |
| WAN test from home inconclusive | Distinguished LAN, NAT loopback and genuine external egress; checked actual mobile data | Test from the intended network boundary |
| HTTP redirect not serving ACME | Moved redirects into a fallback location and validated the static challenge route | Location precedence matters |
| First challenge probe returned 301 despite syntax pass | Restored pre-change baseline, then retried with bounded readiness checks after a graceful reload | Test actual response status and bytes, not syntax alone |
| Certificate automation setup | Reconfigured each lineage against CA staging, compared fingerprints and reused the existing timer | Avoid unnecessary live issuance and duplicate schedules |
| External administrative test returned 403 | Confirmed intentional access-denial behavior at tested locations and preserved LAN access | A denied request can be the expected result |
| Legacy GitHub Pages still listed custom domain | Checked public DNS and NGINX response before unpublishing, then rechecked both names | Verify dependency before retiring legacy hosting |

## Operational checks

These read-only checks are examples for an authorized gateway. Review outputs privately; never publish a full NGINX configuration dump.

```bash
sudo nginx -t
systemctl is-active nginx firewalld sshd zabbix-agent
systemctl --failed
getenforce
systemctl list-timers --all
```

A passing syntax test does not replace HTTP, TLS and upstream checks. Compare runtime and persistent firewall configuration before changing either. No live configuration changes are required to use this case study.
