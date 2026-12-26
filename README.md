# homebrew-tap

[Homebrew](https://brew.sh) formulas for my tools.

| Tool | Install |
|---|---|
| [hunch](https://github.com/vmsh-mount/hunch): save ideas from the terminal | `brew install vmsh-mount/tap/hunch` |

## Releasing a new version

1. In the tool's repo, tag and push the version, such as `v0.2.0`.
2. Get the checksum: `curl -fsSL <url of the tag's .tar.gz> | shasum -a 256`
3. Update `url` and `sha256` in `Formula/`, then commit and push.
