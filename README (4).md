# Sanitized configuration excerpts

The following examples explain the recorded implementation. They are not full configuration exports and are not ready-to-deploy files.

## Example HTTP redirect and ACME exception

This illustrates the later renewal design with example-only DNS names and a generic webroot.

```nginx
server {
    listen 80;
    server_name portfolio.example.com www.portfolio.example.com;

    location ^~ /.well-known/acme-challenge/ {
        root /var/www/acme-example;
        default_type text/plain;
        autoindex off;
        try_files $uri =404;
    }

    location / {
        return 301 https://$host$request_uri;
    }
}
```

Only the challenge tokens are served by the dedicated webroot. A server-level unconditional redirect can prevent this exception from being reached. Use the actual authorized hostnames and validate a controlled change before deployment.

## Reverse-proxy concept

```nginx
# Illustrative location fragment, inside a separately configured HTTPS vhost.
location / {
    proxy_pass http://192.0.2.10:8080;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
}
```

The address is reserved for documentation and is not a live endpoint. Port and headers demonstrate the concept only. Administrative routes require independently reviewed access controls, not this example alone.

## Renewal service concept

```ini
[Service]
Type=oneshot
User=root
UMask=0077
TimeoutStartSec=1h
# ExecStart uses the installed Certbot and validated deployment hook.
```

The deployment hook in the recorded implementation performed syntax validation before a graceful reload. The actual timer ran twice daily with a randomized delay and Persistent=true. The full unit and hook installation are not reproduced; use existing approved configuration and review security before changing it.

## Intentionally excluded

- Live virtual hosts and real upstream addresses.
- Full firewall, DNS and gateway configuration.
- Private keys, tokens, certificate renewal files, raw configurations and archives.
- Unredacted monitoring and access logs.
