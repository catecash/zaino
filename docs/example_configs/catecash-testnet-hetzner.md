# Hosted Catecash testnet wallet gateway

`catecash-testnet-2` (`91.99.162.121`) runs Zebra RPC on `127.0.0.1:34352`. Zaino uses the [testnet config](catecash-testnet-hetzner.toml) to verify the validator's chain and genesis before serving gRPC over TLS on port 443. The wallet URL is `https://wallet-testnet.catecash.com:443`; its Cloudflare A record points directly to the node with DNS only. Zebra RPC and P2P remain unavailable on the public interface.

The [service](catecash-testnet-zaino.service) runs as `catecash` and depends on the testnet node. Certbot issued the certificate for `wallet-testnet.catecash.com`; the [renewal hook](catecash-testnet-zaino-renew.sh) copies renewed material into a group-readable directory and restarts Zaino. The certificate expires on 2027-02-21 UTC and renews automatically. The ARM release binary has SHA-256 `bfb55b157b4f622681672d344cd863b9c0f42a329f58b193314a0d9909a33e19`.

Verify after deployment:

```sh
systemctl status catecash-testnet catecash-testnet-zaino
certbot certificates
```

Connect a Catecash testnet CLI wallet with an isolated data directory:

```sh
zingolib-cli --chain catecash-testnet --server https://wallet-testnet.catecash.com:443 --data-dir /path/to/catecash-testnet-wallet info
```

On 2026-11-24 UTC, a remote Zingolib client verified TLS, reported `GetLightdInfo.chainName == catecash-testnet`, branch `b80dae22`, and height 103. It saved a testnet wallet at height 105. After a Zaino service restart, the client reported height 106. The gateway's validator identity check uses the published genesis `15999c77e978a180c2f3fe2ec8478f8123e5c923f20bedaaf1b156fc38c4dda2`.

A spendable test coin source and wallet app release remain separate work. The current miner pays an unspendable test-vector address.
