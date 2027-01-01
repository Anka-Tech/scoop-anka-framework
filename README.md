# scoop-anka-framework

Scoop bucket for the Anka framework on Windows. It installs only the `anka-setup` installer; `anka-setup` then sets up the framework.

```powershell
scoop bucket add anka-framework https://github.com/Anka-Tech/scoop-anka-framework
scoop install anka
anka-setup
```

This repo holds only the manifest (`bucket/anka.json`), updated by the release, and `bin/checkver.ps1`.

## Checking the manifest

After editing the manifest, run from the repo root, with Scoop installed:

```powershell
.\bin\checkver.ps1 anka      # checks the version found by checkver
.\bin\checkver.ps1 anka -u   # also rewrites the manifest with the new URL and hash
```

## Privacy

The privacy policy of the Anka CLI and of `anka-setup` is in [docs/legal/PRIVACY.md](docs/legal/PRIVACY.md).
