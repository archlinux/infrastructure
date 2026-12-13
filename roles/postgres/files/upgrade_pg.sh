#!/bin/bash
set -e

## Set the old version that we want to upgrade from.
TO_VERSION=$(pacman -Q postgresql | grep -Po '(?<=postgresql )[0-9]+\.[0-9]')

to_major=${TO_VERSION%%.*}
if (( $to_major != 18 )); then
	# NOTE: When this happens you should check the changelog and add any
	# necessary changes here. Then bump the version check.
	echo "ERROR: major upgrade detected, aborting..."
	exit 1
fi

FROM_VERSION="$(cat /var/lib/postgres/data/PG_VERSION)"
if [[ $FROM_VERSION == $TO_VERSION ]]; then
	echo "ERROR: from and to versions are equal. Have you already updated?! Aborting..."
	exit 1
fi

# free space check: pg_upgrade copies the data files into the new cluster
# while the old one is kept as a backup, so we need at least 1x the database
# size; require 2.5x to leave headroom for WAL and regular operation afterwards
database_size=$(du --summarize --block-size=1 /var/lib/postgres/data | cut --fields=1)
available_space=$(df --local --output=avail --block-size=1 /var/lib/postgres/data | tail --lines=1)
required_space=$((database_size * 5 / 2))
if (( available_space < required_space )); then
	echo "ERROR: not enough free space for upgrade with backup; need $required_space bytes, have $available_space bytes, aborting..."
	exit 2
fi

if [[ -d /var/lib/postgres/data-$FROM_VERSION ]]; then
	echo "ERROR: backup data-$FROM_VERSION directory already exists, aborting..."
	exit 3
fi

pacman -S --needed "postgresql-old-upgrade>=$FROM_VERSION"

# mask postgresql.service to make sure that other services with
# Wants=postgresql.service and Restart=on-failure will not start
# it again during the upgrade
systemctl mask postgresql.service
systemctl daemon-reload
systemctl stop postgresql.service

# rename the old cluster and create a new empty 'data' directory for initdb
mv /var/lib/postgres/{data,data-$FROM_VERSION}
mkdir /var/lib/postgres/data
chown postgres: /var/lib/postgres/data
chattr -f +C /var/lib/postgres/data || :

# initialize the new cluster
su - postgres -c 'initdb --locale C.UTF-8 -E UTF8 -D /var/lib/postgres/data'

# copy existing configuration and SSL certs from the old cluster
for f in pg_hba.conf postgresql.conf {fullchain,chain,privkey}.pem; do
	if [[ -e /var/lib/postgres/data-$FROM_VERSION/$f ]]; then
		cp -av /var/lib/postgres/{data-$FROM_VERSION,data}/$f
	fi
done

# enable checksums on the old cluster; fails when already enabled
su - postgres -c "/opt/pgsql-$FROM_VERSION/bin/pg_checksums -e -P \
	-D /var/lib/postgres/data-$FROM_VERSION" || :

# running pg_upgrade from /tmp so it can create pg_upgrade_internal.log
su - postgres -c "cd /tmp && \
	pg_upgrade -b /opt/pgsql-$FROM_VERSION/bin/ -B /usr/bin/ \
	-d /var/lib/postgres/data-$FROM_VERSION -D /var/lib/postgres/data"

# unmask and start postgresql.service
systemctl unmask postgresql.service
systemctl daemon-reload
systemctl start postgresql.service

su - postgres -c 'vacuumdb --all --analyze-in-stages'
