# Troubleshooting

## Incident 001 — MySQL Killed by Linux OOM Killer

### Symptom

MySQL failed to start.

```bash
sudo systemctl status mysql
```

reported:

```text
Active: failed (Result: oom-kill)
Status: "InnoDB initialization in progress"
```

The server had approximately 1 GB of RAM.

```bash
free -h
```

showed no swap configured.

### Root Cause

The EC2 lab instance experienced memory pressure while MySQL/InnoDB was starting. The Linux Out Of Memory (OOM) mechanism terminated MySQL.

### Resolution

A 2 GB swap file was created:

```bash
sudo fallocate -l 2G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
```

Verification:

```bash
sudo swapon --show
free -h
```

Expected result:

```text
NAME      TYPE SIZE USED PRIO
/swapfile file   2G   ...   ...
```

Persistence was added to `/etc/fstab`:

```text
/swapfile none swap sw 0 0
```

The failed systemd state was then cleared and MySQL restarted:

```bash
sudo systemctl reset-failed mysql
sudo systemctl start mysql
sudo systemctl status mysql --no-pager
```

### Lessons Learned

- Check resource constraints when services are unexpectedly killed.
- `systemctl status`, `journalctl`, `free`, and `dmesg` are valuable troubleshooting tools.
- Swap is useful as a lab safety net but is not a substitute for correct production instance sizing.
- Troubleshooting evidence should be documented as part of operational knowledge.

## Useful Diagnostics

```bash
free -h
sudo swapon --show
sudo systemctl status mysql --no-pager
sudo journalctl -u mysql -n 100 --no-pager
sudo dmesg -T | grep -Ei 'oom|out of memory|killed process' | tail -20
sudo ss -tulpn
df -h
uptime
```
