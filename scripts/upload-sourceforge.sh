#!/usr/bin/env bash
# Publish a completed ISO to SourceForge's public FRS via verified-host SFTP.
set -euo pipefail

: "${SF_USERNAME:?SOURCEFORGE_USERNAME repository variable is required}"
: "${SF_PROJECT:?SOURCEFORGE_PROJECT repository variable is required}"
: "${SF_PRIVATE_KEY:?SOURCEFORGE_SSH_PRIVATE_KEY secret is required}"
[[ "$SF_USERNAME" =~ ^[a-zA-Z0-9][a-zA-Z0-9._-]*$ ]] || { echo 'Invalid SourceForge username' >&2; exit 1; }
[[ "$SF_PROJECT" =~ ^[a-zA-Z0-9][a-zA-Z0-9_-]*$ ]] || { echo 'Invalid SourceForge project name' >&2; exit 1; }

if [[ "${1:-}" == --check ]]; then
    echo 'SourceForge settings are present (connection not tested).'
    exit 0
fi
network_check=false
diagnose=false
if [[ "${1:-}" == --network-check ]]; then
    network_check=true
elif [[ "${1:-}" == --diagnose ]]; then
    diagnose=true
else
    [[ $# == 1 && -f "$1" ]] || { echo 'ISO file missing or incorrect arguments' >&2; exit 1; }
    : "${GITHUB_RUN_ID:?GITHUB_RUN_ID required}"
    : "${GITHUB_RUN_ATTEMPT:?GITHUB_RUN_ATTEMPT required}"
    [[ "$GITHUB_RUN_ID" =~ ^[0-9]+$ && "$GITHUB_RUN_ATTEMPT" =~ ^[0-9]+$ ]] || { echo 'Invalid GitHub run identifier' >&2; exit 1; }
    [[ "$1" == build-config/Anatol-X-1.0-Pre-Release-amd64.iso ]] || { echo 'Unexpected ISO path' >&2; exit 1; }
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
chmod 700 "$work"

# The SourceForge-published ED25519 fingerprint, not trust-on-first-use.
# https://sourceforge.net/p/forge/documentation/SSH%20Key%20Fingerprints/
expected='SHA256:209BDmH3jsRyO9UeGPPgLWPSegKmYCBIya0nR/AWWCY'
echo 'Checking SourceForge SSH host key (frs.sourceforge.net:22)...'
if ! ssh-keyscan -T 15 -t ed25519 frs.sourceforge.net > "$work/scanned" 2> "$work/scan-error"; then
    reason='No usable SSH host key returned; check DNS, port 22 and SourceForge service availability.'
    if grep -qi 'connection refused' "$work/scan-error"; then reason='Connection refused on SourceForge SSH port 22.'
    elif grep -qi 'timed out\|connection timeout' "$work/scan-error"; then reason='Connection to SourceForge SSH port 22 timed out.'
    elif grep -qi 'resolve\|name or service not known\|temporary failure in name' "$work/scan-error"; then reason='Could not resolve the SourceForge hostname.'
    elif grep -qi 'network is unreachable\|no route to host' "$work/scan-error"; then reason='Network route to SourceForge is unavailable.'
    fi
    echo "::error::SourceForge SSH host key retrieval failed: $reason" >&2
    if [[ -s "$work/scan-error" ]]; then cat "$work/scan-error" >&2; fi
    exit 1
fi
: > "$work/known_hosts"
while IFS= read -r line; do
    [[ -n "$line" && "$line" != \#* ]] || continue
    printf '%s\n' "$line" > "$work/candidate"
    fingerprint=$(ssh-keygen -lf "$work/candidate" -E sha256 | awk '{print $2}')
    if [[ "$fingerprint" == "$expected" ]]; then
        printf '%s\n' "$line" >> "$work/known_hosts"
    fi
done < "$work/scanned"
[[ -s "$work/known_hosts" ]] || { echo '::error::SourceForge host key fingerprint mismatch; connection stopped.' >&2; exit 1; }
if [[ "$network_check" == true ]]; then
    echo 'SourceForge host key verified. User authentication and folder permissions have not been tested.'
    exit 0
fi

printf '%s\n' "$SF_PRIVATE_KEY" > "$work/key"
chmod 600 "$work/key"
unset SF_PRIVATE_KEY

destination="/home/frs/project/${SF_PROJECT}/1.0 Pre-Release"
if [[ "$diagnose" == true ]]; then
    # Read-only: authenticate and change directory; never list, create or upload.
    printf 'cd "%s"\n' "$destination" > "$work/diagnose-batch"
    echo 'Testing SSH authentication and pre-release folder access (read-only)...'
    if ! sftp -b "$work/diagnose-batch" -i "$work/key" \
        -o BatchMode=yes -o IdentitiesOnly=yes -o StrictHostKeyChecking=yes \
        -o "UserKnownHostsFile=$work/known_hosts" \
        "${SF_USERNAME}@frs.sourceforge.net" > "$work/sftp-output" 2>&1; then
        cat "$work/sftp-output" >&2
        reason='SFTP authentication or folder access failed; see job log.'
        if grep -qi 'permission denied (publickey)' "$work/sftp-output"; then reason='SSH public-key authentication failed.'
        elif grep -qi 'invalid format\|error in libcrypto' "$work/sftp-output"; then reason='SSH private key format could not be read.'
        elif grep -qi 'no such file\|couldn.t canonicalize' "$work/sftp-output"; then reason='Pre-release folder not found or inaccessible.'
        elif grep -qi 'permission denied' "$work/sftp-output"; then reason='SFTP permission denied; check account and folder access.'
        elif grep -qi 'connection refused' "$work/sftp-output"; then reason='SourceForge SSH connection refused.'
        elif grep -qi 'timed out' "$work/sftp-output"; then reason='SourceForge SSH connection timed out.'
        fi
        echo "::error::$reason" >&2
        exit 1
    fi
    echo 'SourceForge authentication and folder access succeeded. Nothing was uploaded.'
    exit 0
fi

echo 'Connecting to SourceForge and uploading the ISO...'
name="Anatol-X-1.0-Pre-Release-amd64-${GITHUB_RUN_ID}-${GITHUB_RUN_ATTEMPT}.iso"
# Double quotes are required in SFTP batch commands because the folder contains
# a space. The project name and generated filename are restricted above.
# The folder must already exist. Both names are public; an interrupted upload
# can leave a partial file that must be removed manually.
printf 'put "%s" "%s/%s.uploading"\nrename "%s/%s.uploading" "%s/%s"\n' \
    "$1" "$destination" "$name" "$destination" "$name" "$destination" "$name" > "$work/batch"
sftp -b "$work/batch" -i "$work/key" \
    -o BatchMode=yes -o IdentitiesOnly=yes -o StrictHostKeyChecking=yes \
    -o "UserKnownHostsFile=$work/known_hosts" \
    "${SF_USERNAME}@frs.sourceforge.net"
echo "SourceForge upload completed: ${name}"
echo 'Note: file listings and mirrors can take time to update.'
