#!/usr/bin/env bash
# Improved userdata for Azure VM
# - Fail fast and safe bash options
# - Non-interactive apt
# - Robust installs with --no-install-recommends
# - Checks for commands before using them (ufw)
# - Fixes group/user handling (add azureuser to www-data)
# - Ensures apache enabled and started
# - Uses curl --fail and checks downloads
# - Prefers index.php over index.html in Apache DirectoryIndex
# - Keeps instance metadata available but as metadata.json (not primary index)
set -euo pipefail

LOG() { printf '%s %s\n' "$(date --iso-8601=seconds)" "$*"; }

# Ensure noninteractive installs
export DEBIAN_FRONTEND=noninteractive

# Update and install packages
LOG "Updating apt and installing packages..."
apt-get update -y
apt-get install -y --no-install-recommends apache2 php php-curl libapache2-mod-php php-mysql jq curl ca-certificates

# Optional: install ufw if desired (many cloud images don't need it)
if command -v ufw >/dev/null 2>&1; then
  LOG "Configuring UFW to allow Apache (if ufw is active)..."
  # Only add rule; if ufw inactive this is harmless
  ufw allow 'Apache Full' || LOG "ufw allow command returned non-zero exit code"
else
  LOG "ufw not present; skipping firewall configuration"
fi

# Ensure the azureuser exists before modifying groups
if id -u azureuser >/dev/null 2>&1; then
  LOG "Adding azureuser to www-data group so it can manage web files..."
  usermod -aG www-data azureuser
else
  LOG "User azureuser not present, creating it and adding to www-data"
  # create with no password and add to www-data; adjust as needed
  useradd -m -s /bin/bash -G www-data azureuser || true
fi

# Prepare web root with safe, group-friendly permissions
LOG "Preparing /var/www ..."
mkdir -p /var/www/html

# Set ownership to azureuser:www-data so web files are group-managed by www-data
chown -R azureuser:www-data /var/www

# setgid bit ensures new files inherit group www-data
chmod 2775 /var/www
# directories: rwxrwsr-x (2775), files: rw-rw-r--
find /var/www -type d -exec chmod 2775 {} \;
find /var/www -type f -exec chmod 0664 {} \;

cd /var/www/html

# Download and save instance metadata (pretty-printed) as metadata.json.
# We deliberately do NOT overwrite index.* so metadata is accessible but not the default index.
IMDS_URL="http://169.254.169.254/metadata/instance?api-version=2021-02-01"
LOG "Fetching Azure instance metadata to metadata.json (will be pretty-printed with jq)..."
if curl --fail -sS -H "Metadata: true" --noproxy "*" "$IMDS_URL" | jq '.' > metadata.json; then
  LOG "Metadata successfully written to metadata.json"
else
  LOG "Warning: failed to fetch instance metadata from IMDS"
fi

# Create a simple HTML wrapper for metadata (optional). This keeps metadata separate from default index.
if [ -f metadata.json ]; then
  LOG "Creating metadata.html (wrapper for metadata.json)"
  {
    echo '<!doctype html>'
    echo '<html><head><meta charset="utf-8"><title>Instance metadata</title></head><body><pre>'
    # HTML-escape is not performed because jq output is safe for <pre>, but if you expect HTML in metadata consider escaping.
    cat metadata.json
    echo '</pre></body></html>'
  } > metadata.html
  # ownership/permissions
  chown azureuser:www-data metadata.json metadata.html || true
  chmod 0644 metadata.json metadata.html
fi

# Download example index.php from upstream repository (if available)
APP_URL="https://raw.githubusercontent.com/Azure/vm-scale-sets/master/terraform/terraform-tutorial/app/index.php"
LOG "Downloading example index.php from $APP_URL ..."
if curl --fail -sS -o index.php "$APP_URL"; then
  LOG "index.php downloaded"
  chown azureuser:www-data index.php || true
  chmod 0644 index.php
else
  LOG "Warning: failed to download example index.php"
fi

# Ensure Apache serves index.php before index.html by updating dir.conf (Debian/Ubuntu)
DIR_CONF="/etc/apache2/mods-enabled/dir.conf"
if [ -w "$DIR_CONF" ]; then
  LOG "Ensuring Apache DirectoryIndex prefers index.php over index.html ..."
  # Replace the DirectoryIndex line to put index.php first
  # Example desired: DirectoryIndex index.php index.html index.cgi index.pl index.xhtml index.htm
  sed -i 's/DirectoryIndex .*/DirectoryIndex index.php index.html index.cgi index.pl index.xhtml index.htm/' "$DIR_CONF"
  LOG "Reloading Apache configuration"
  systemctl reload apache2 || LOG "systemctl reload apache2 returned non-zero exit code"
else
  LOG "Cannot modify $DIR_CONF (missing or not writable). Skipping DirectoryIndex adjustment."
fi

# Enable and start apache2
LOG "Enabling and starting apache2..."
systemctl enable --now apache2

LOG "Done. Web root: /var/www/html. - index.php (if downloaded) will be preferred over index.html. metadata.json and metadata.html are available if needed."