# Catecash devnet wallet endpoint

The `catecash-devnet-1` Hetzner server runs Zebra RPC on `127.0.0.1:34342` and
Zaino gRPC over TLS on `0.0.0.0:443`. The wallet endpoint is
`https://wallet-devnet.catecash.com:443`. The DNS A record must point directly
to `157.90.173.220` (Cloudflare **DNS only**) because the Cloudflare proxy
returns HTTP 403 for the wallet's gRPC requests.

The Hetzner Cloud firewall `catecash-devnet-wallet` allows inbound TCP 22,
80, 443, and 34343. Port 80 is used by Certbot's HTTP challenge; port 443 serves
the wallet; port 34343 serves the devnet P2P seed. Zebra's RPC port remains
closed to remote clients. A remote TCP check reached `devnet.catecash.com:34343`
on 2026-11-23.

The server uses:

- `/etc/catecash/zaino.toml` from `catecash-devnet-hetzner.toml`
- `/etc/systemd/system/catecash-zaino.service` from `catecash-zaino.service`
- `/etc/letsencrypt/renewal-hooks/deploy/catecash-zaino-renew.sh` from
  `catecash-zaino-renew.sh`

The renewal hook copies the certificate and private key into
`/etc/catecash/tls` with `catecash` group read access and restarts Zaino after
renewal. `catecash-zaino.service` is enabled at boot and when
`catecash-devnet.service` starts. A node restart also restarts Zaino.

Verify the services and TLS endpoint:

```sh
systemctl status catecash-devnet catecash-zaino
certbot certificates
```

`GetLightdInfo` should report `chainName: catecash-devnet`; `GetLatestBlock`
should report a height matching the devnet tip. The wallet's server screen must
save the HTTPS hostname, not the bare IP (the TLS certificate names the
hostname).
