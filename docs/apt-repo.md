# Self-hosted apt repository

Replace Launchpad with a private apt repo on one of the Ubuntu servers.

## Tool

**reprepro** — simple, one config file, good for a small number of packages.

(Aptly is the alternative if snapshots and rollbacks are needed later.)

## Setup

```bash
sudo apt install reprepro nginx gnupg
```

Generate a dedicated signing key:

```bash
gpg --full-generate-key
# RSA, 4096, no expiry, or a long expiry
# Note the key ID
```

Create the repo:

```bash
sudo mkdir -p /var/www/apt/conf
sudo chown -R $USER:$USER /var/www/apt
```

`/var/www/apt/conf/distributions`:

```
Origin: odofad
Label: odofad stable
Codename: resolute
Architectures: amd64
Components: main
Description: Serval and related tools
SignWith: <KEYID>
```

Optional `/var/www/apt/conf/options`:

```
verbose
ask-passphrase
```

Export the public key so clients can verify:

```bash
gpg --export --armor <KEYID> > /var/www/apt/key.asc
```

## Adding packages

```bash
cd /var/www/apt
reprepro includedeb resolute /path/to/package.deb
```

## Serving

Nginx site (or use an existing one):

```nginx
server {
    listen 80;
    server_name apt.example.local;
    root /var/www/apt;
    autoindex on;
}
```

## Client

```bash
sudo mkdir -p /etc/apt/keyrings
curl -fsSL http://apt.example.local/key.asc | sudo gpg --dearmor -o /etc/apt/keyrings/odofad.gpg

echo "deb [signed-by=/etc/apt/keyrings/odofad.gpg] http://apt.example.local resolute main" \
  | sudo tee /etc/apt/sources.list.d/odofad.list

sudo apt update
```

## Notes

- Keep the GPG key secure. Use a passphrase or an unattended signing setup if you automate uploads.
- For multiple Ubuntu releases, add more blocks in `distributions` (same key, different Codename).
- The Serval autoinstall configs and package docs will point at this repo once it is live.
