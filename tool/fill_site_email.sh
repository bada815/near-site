#!/bin/sh
# Replace {{CONTACT_EMAIL}} in web/**/*.html with CONTACT_EMAIL from a .env file.
# Usage: tool/fill_site_email.sh path/to/.env.release
# Works with macOS and Linux (uses perl -pi, no sed -i differences).
set -eu

ENV_FILE=${1:-}
if [ -z "$ENV_FILE" ]; then
  echo "usage: $0 path/to/.env.release" >&2
  exit 2
fi
if [ ! -f "$ENV_FILE" ]; then
  echo "error: file not found: $ENV_FILE" >&2
  exit 1
fi

# Last CONTACT_EMAIL=... line wins; optional "export ", surrounding quotes, CR and spaces removed.
CONTACT_EMAIL=$(sed -n 's/^[[:space:]]*\(export[[:space:]]\{1,\}\)\{0,1\}CONTACT_EMAIL[[:space:]]*=[[:space:]]*//p' "$ENV_FILE" \
  | tail -n 1 | tr -d '\r' \
  | sed -e 's/[[:space:]]*$//' -e 's/^"\(.*\)"$/\1/' -e "s/^'\(.*\)'$/\1/")

if [ -z "$CONTACT_EMAIL" ]; then
  echo "error: CONTACT_EMAIL is missing or empty in $ENV_FILE" >&2
  exit 1
fi
# Allow only plain address characters so the value is safe in HTML and mailto:.
if printf '%s' "$CONTACT_EMAIL" | grep -q '[^A-Za-z0-9._%+@-]'; then
  echo "error: CONTACT_EMAIL contains unexpected characters: $CONTACT_EMAIL" >&2
  exit 1
fi
case "$CONTACT_EMAIL" in
  ?*@?*.?*) ;;
  *) echo "error: CONTACT_EMAIL does not look like an email address: $CONTACT_EMAIL" >&2; exit 1 ;;
esac

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
WEB_DIR="$SCRIPT_DIR/../web"
if [ ! -d "$WEB_DIR" ]; then
  echo "error: web directory not found: $WEB_DIR" >&2
  exit 1
fi

export CONTACT_EMAIL
find "$WEB_DIR" -type f -name '*.html' -exec perl -pi -e 's/\{\{CONTACT_EMAIL\}\}/$ENV{CONTACT_EMAIL}/g' {} +

if grep -rl '{{CONTACT_EMAIL}}' "$WEB_DIR" --include='*.html' >/dev/null 2>&1; then
  echo "error: placeholder still present after replacement" >&2
  exit 1
fi
echo "CONTACT_EMAIL filled: $CONTACT_EMAIL"
