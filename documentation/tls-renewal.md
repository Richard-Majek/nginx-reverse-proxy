# TLS certificate lifecycle and renewal

## Historical progression

The initial internal implementation used DNS-01 validation, suitable before public HTTP was forwarded. Four certificate renewal simulations had succeeded at the earlier December 18 checkpoint. The later website release added a certificate covering apex and www names.

After public HTTP ingress was available, renewal settings were audited and converted to HTTP-01 webroot. This is the later recorded design, and takes precedence over earlier DNS-based automation in the historical runbooks.

## Final recorded design

- Five certificate lineages: one for the public portfolio's two names, and four for restricted administrative virtual hosts.
- Dedicated gateway-local ACME webroot, separate from the Apache production and staging content and from private key storage.
- Static challenge location available over HTTP; ordinary requests still redirect to HTTPS.
- Existing Certbot renewal settings reconfigured individually, using the CA staging service to test the new challenge method.
- Live certificate fingerprints were checked before and after each reconfiguration; all remained unchanged.
- Existing persistent systemd timer reused: twice daily, randomized delay up to one hour.
- Existing root-owned deployment hook inspects NGINX syntax before graceful reload.

## Safe operational boundary

A staging simulation confirms the new renewal configuration works under the tested conditions; it does not renew or replace the actual certificate. Five individual simulations passed. A combined dry-run with deploy hook and first real scheduled renewal were not observed in the closure record. Verify the actual served certificate after a real renewal.

Do not force live renewals merely to test a workflow. Do not expose private key directories in the challenge webroot or open administrative HTTPS routes. Review the current installed Certbot version and vendor guidance before replicating the procedure.

## Read-only checks

```bash
systemctl list-timers --all | grep certbot
systemctl status certbot-renew.timer --no-pager
sudo certbot certificates
sudo nginx -t
```

Inspect certificate and journal outputs privately before sharing; they may disclose administrative hostnames or certificate paths.
