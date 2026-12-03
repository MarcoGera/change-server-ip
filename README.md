# change-server-ip

Small utility for servers running **3x-ui** + **telemt/MTProxyL**.  
It replaces the old public server IP with a new one in known config files, creates a backup, and restarts affected services.

## What it changes

- `/etc/x-ui/install-result.env` (`XUI_ACCESS_URL`)
- `/opt/mtproxyl/settings.conf` (`CUSTOM_IP`)
- `/opt/mtproxyl/mtproxy/config.toml` (`public_host`)
- `/opt/mtproxyl/.web-public-ip`
- `/etc/telemt/telemt.toml` (`[general.links].public_host`)

Before changing anything, it creates a backup in:

```text
/root/ip-change-backup-YYYYMMDD-HHMMSS/
```

## Requirements

- Linux
- Python 3.8+
- root privileges
- systemd (for service restart)

## Install

```bash
git clone <YOUR_REPO_URL> change-server-ip
cd change-server-ip
sudo ./install.sh
```

Or manual install:

```bash
sudo install -m 0755 ./change-server-ip /usr/local/bin/change-server-ip
```

## Usage

Auto-detect old IP and replace with new one:

```bash
sudo change-server-ip 1.2.3.4
```

Specify old and new IP explicitly:

```bash
sudo change-server-ip 1.2.3.4 5.6.7.8
```

Dry run (show changes, do not modify files):

```bash
sudo change-server-ip 1.2.3.4 --dry-run --scan
```

## Options

```text
positional arguments:
  new_ip              New server IP address (prompted if omitted)
  old_ip              Old IP address (auto-detected if omitted)

options:
  -h, --help          Show help
  --old OLD_OPT       Old IP address (alternative to positional)
  --dry-run           Show what would change, do not modify files
  --no-restart        Do not restart services
  --restart-xui       Also restart x-ui if active
  --restart-mtproxyl  Also restart mtproxyl if active
  --scan              Scan common config dirs for leftover old IP
```

## Notes

- The script restarts `telemt` by default if it is active, so the new `public_host` is applied.
- `x-ui` usually does not need restart for `install-result.env`; use `--restart-xui` only if needed.
- Historical log files are not modified.
- 3x-ui inbound/host settings in the database are not modified; they usually do not contain the server public IP. If you configured IP-based hosts/links in the panel, update them in the 3x-ui UI.
