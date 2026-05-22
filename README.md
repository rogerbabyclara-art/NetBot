# NetBot - Network Troubleshooting Bot

AI-powered network diagnostics triggered via GitHub Issues.

## Quick Start

1. **Fork/clone this repo**
2. **Add Secrets** (Settings → Secrets → Actions):
   - `VPS_HOST` = your VPS IP (e.g., `43.161.254.31`)
   - `VPS_USER` = SSH username (e.g., `ubuntu`)
   - `VPS_PASSWORD` = SSH password

3. **Add a self-hosted runner** (optional, for private VPS access):
   - Go to repo Settings → Actions → Runners
   - Add a new runner (Linux x64)
   - Run the config commands on your VPS
   - Start the runner: `./run.sh`

4. **Trigger diagnostics** by:
   - Creating a GitHub Issue and commenting `/netbot`
   - Or manually running the workflow from Actions tab

## Commands

| Comment | Action |
|---------|--------|
| `/netbot` | Run full diagnostic |
| `/netbot quick` | Quick status check only |
| `/netbot network` | Network-focused diagnostics |

## Example

```markdown
<!-- New Issue -->
Title: VPS Diagnostics

Comment:
/netbot
```

NetBot will automatically run diagnostics and post results as a comment.

## Requirements

- GitHub Actions enabled
- Self-hosted runner (for password-based SSH)
- SSH access to target VPS

## License

MIT