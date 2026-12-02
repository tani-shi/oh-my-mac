#!/bin/zsh
# Claude Code MCP headersHelper: authenticate Google Cloud remote MCP servers
# as the active gcloud account.
#
# Claude Code runs this on each connection and again after a 401 or 403. gcloud
# caches the token and refreshes it only near expiry. The token stays inside
# Claude Code: this is not a tool call, and its output never reaches the
# conversation.
#
# Without an Authorization header Claude Code falls back to OAuth, which these
# servers reject at connection time. The placeholder keeps the server connected
# when gcloud is missing or logged out: calls fail with Google's 401 until
# `gcloud auth login`, and the retry then picks up a real token.
set -u

token=$(gcloud auth print-access-token 2>/dev/null) || token="gcloud-logged-out"
jq -n --arg token "$token" '{Authorization: "Bearer \($token)"}'
