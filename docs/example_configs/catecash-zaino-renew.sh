#!/bin/sh
set -eu

install -d -o root -g catecash -m 0750 /etc/catecash/tls
install -o root -g catecash -m 0640 /etc/letsencrypt/live/wallet-devnet.catecash.com/fullchain.pem /etc/catecash/tls/fullchain.pem
install -o root -g catecash -m 0640 /etc/letsencrypt/live/wallet-devnet.catecash.com/privkey.pem /etc/catecash/tls/privkey.pem
systemctl try-restart catecash-zaino.service
