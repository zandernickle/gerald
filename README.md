# Clawdbot Config

Private infrastructure configuration for the clawdbot system.

## Contents

- `pf/` — packet filter firewall rules
- `dnsmasq/` — DNS filtering configuration
- `setup/` — setup notes and security decisions
- `scripts/` — launch script templates (no secrets)

## Security Notes

- Secrets are stored in macOS Keychain, never in this repo
- YubiKey required for all sudo operations
- Gerald runs as sandboxed user with no admin access
