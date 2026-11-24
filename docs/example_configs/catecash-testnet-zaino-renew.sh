#!/bin/sh
set -eu
install -d -m 0750 -o root -g catecash /etc/catecash/tls
install -m 0640 -o root -g catecash /etc/letsencrypt/live/wallet-testnet.catecash.com/fullchain.pem /etc/catecash/tls/fullchain.pem
install -m 0640 -o root -g catecash /etc/letsencrypt/live/wallet-testnet.catecash.com/privkey.pem /etc/catecash/tls/privkey.pem
systemctl try-restart catecash-testnet-zaino.service
