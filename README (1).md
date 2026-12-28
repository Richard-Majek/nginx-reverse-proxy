# Read-only gateway diagnostic example

The newly prepared `health-check.sh` demonstrates selected operational checks. It does not install packages, edit configuration, restart services, alter firewall rules or run certificate renewal.

Run on a gateway you administer:

```bash
sudo bash scripts/health-check.sh
```

To optionally check the authorized public HTTPS portfolio:

```bash
sudo bash scripts/health-check.sh https://richardmajek.com
```

The optional check uses normal TLS verification and a bounded timeout. It does not use an insecure certificate bypass. A local request does not establish external reachability; test from a genuine external network when required.

The sample was syntax-checked for this repository but was not executed on the live gateway. Review the output before sharing; systemd and NGINX errors may disclose local configuration or host details.
