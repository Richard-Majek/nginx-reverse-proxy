# Recorded validation and limitations

Observations below come from the private technical records and user-provided terminal output, not fresh tests run for this repository.

| Evidence | Observed outcome | Qualification |
|---|---|---|
| Original gateway acceptance | NGINX 1.24 on RHEL 8.10; syntax OK; core services active; SELinux enforcing | December 18 checkpoint |
| Agent/status | Agent ping = 1; local status HTTP 200; LAN status denied | Earlier monitoring integration |
| Dashboard | 3 Linux hosts available | Point-in-time |
| Website scenario latency | NGINX 34.84 ms; Zabbix 156.14 ms; HTTP 200 | Earlier scenario measurements, not SLA |
| Website failure alert | High problem produced | Notification delivery and recovery evidence not fully proven |
| Historical TLS automation | 4/4 DNS-01 simulations successful | Superseded by later renewal method |
| Integrated archive validation | 3/3 archive/dump integrity checks passed | Not a restore of that new set |
| Website acceptance | Apex and www HTTP 200 from external tests | Recorded cutover and later post-change checks |
| Restricted routes | 4 administrative sites returned 403 from genuine cellular test | Selected paths only |
| Production release | Website v1.1, Build #5 | Manually promoted from approved staging artifact |
| Latest renewal conversion | 5/5 individual CA staging simulations passed | HTTP-01 webroot |
| Live certificate preservation | Fingerprints unchanged for all 5 | No forced live renewal |
| Legacy GitHub Pages retirement | Unpublished; association removed; apex/www returned HTTP 200 and matching content length/ETag | User-provided December 27 checks |

## Not verified or deferred

- First actual scheduled certificate renewal, hook execution following that renewal and externally served renewed certificate.
- Combined dry-run with deploy hook after the later reconfiguration.
- Continuous uptime, alert delivery and long-term certificate expiry escalation.
- Restoring the newer integrated configuration backup and verifying off-host coverage.
- Centralized DNS, long-term logging and any later changes to the lab.

## Evidence sources

The project case study synthesizes the NGINX/Zabbix integration runbook v2.0 (18 Dec 2026), subsequent closure addendum v3.1, the Website CI/CD Implementation and Operations Runbook v1.0 (24–26 Dec 2026), and the later terminal/screenshot confirmation of legacy hosting retirement. Private sources are intentionally not bundled. This is a lab case study, not a production security certification.
