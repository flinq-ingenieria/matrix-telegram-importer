#!/usr/bin/env bash

source ./.venv/bin/activate

source .env

python -m telegram_to_matrix.cli \
       --telegram-export "${1}result.json" \
       --media-dir "${1}" \
       --homeserver $MAT_HOSTNAME \
       --domain $MAT_DOMAIN \
       --as-token $AS_TOKEN \
       --hs-token $HS_TOKEN \
       --synapse-admin-token $ADMIN_TOKEN \
       --bot-mxid $BOT_MXID \
       --state-db \
       ./checkpoint.sqlite \
       --verbose \
       --room-map room_map.yaml \
       --user-map user_map.yaml
