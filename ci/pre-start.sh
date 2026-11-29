#!/usr/bin/env bash
# Runner prep before start-all.sh (the workflow runs this when present).
# Make the doc's agent workspace path writable: the doc's main.py hardcodes
# workspaces=["/srv/agents/w1"]; /srv needs root on Linux.
set -eu
sudo mkdir -p /srv/agents/w1 && sudo chown -R "$USER" /srv/agents
