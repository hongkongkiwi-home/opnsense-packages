<div align="center">

# OPNsense Packages (`opnsense-packages`)

**One signed pkg repository for every OPNsense plugin built by [`hongkongkiwi-selfhosted`](https://github.com/hongkongkiwi-selfhosted). Add a single repo file to your firewall and all of our plugins appear in Firmware → Plugins, with native GUI install and update buttons.**

> Looking for TrueNAS SCALE apps? See [`truenas-packages`](https://github.com/hongkongkiwi-selfhosted/truenas-packages) — the matching Compose catalog.

<p>
  <a href="https://github.com/hongkongkiwi-selfhosted/opnsense-packages/actions/workflows/catalog.yml"><img src="https://github.com/hongkongkiwi-selfhosted/opnsense-packages/actions/workflows/catalog.yml/badge.svg" alt="Catalog CI Status" /></a>
  <a href="https://github.com/hongkongkiwi-selfhosted/opnsense-packages/releases/tag/pkg-catalog"><img src="https://img.shields.io/github/v/release/hongkongkiwi-selfhosted/opnsense-packages?label=catalog" alt="Rolling Catalog Release" /></a>
  <img src="https://img.shields.io/badge/pkg%20repo-RSA%20signed%20(PUBKEY)-3f6b1e.svg" alt="Signed Repository" />
  <img src="https://img.shields.io/badge/OPNsense-25.1%2B-D94F00.svg" alt="OPNsense 25.1+" />
  <img src="https://img.shields.io/badge/FreeBSD-14%20amd64-AB2B28.svg" alt="FreeBSD 14 amd64" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-BSD--2--Clause-blue.svg" alt="License: BSD-2-Clause" /></a>
</p>

<p>
  <a href="#plugin-catalog">Plugin Catalog</a> ·
  <a href="#quick-start">Quick Start</a> ·
  <a href="#how-it-works">How It Works</a> ·
  <a href="#for-plugin-maintainers">Maintainers</a> ·
  <a href="#security">Security</a> ·
  <a href="#troubleshooting">Troubleshooting</a>
</p>

</div>

---

## What is this?

OPNsense is built on FreeBSD `pkg(8)`, and the **Firmware → Plugins** tab lists every `os-*` package found in *all* enabled repositories — not just the official one. This repo exploits that properly:

- Each plugin lives in its own repo (`opnsense-os-*` / `opnsense-*`) and publishes `.pkg` files to its GitHub Releases.
- This repo is the **aggregator**: a workflow downloads every plugin's latest release, runs `pkg repo` over the collected packages inside a FreeBSD VM, signs the catalog, and republishes everything as one rolling GitHub release (`pkg-catalog`).
- GitHub release assets are served from a single stable URL — `releases/latest/download` — which is exactly the shape of a pkg repository base URL. Your firewall already knows how to talk to it.

The result is a normal, signed pkg repository: no custom UI, no forking OPNsense, no third-party mirror hosting. `pkg install`, `pkg upgrade`, dependency resolution and the GUI plugin listing all behave exactly like they do for official plugins.

## Plugin Catalog

| Plugin | Package | Description |
| --- | --- | --- |
| [Huawei Fibre Modem](https://github.com/hongkongkiwi-selfhosted/opnsense-os-huawei-fibre-modem) | `os-huawei-fibre-modem` | Huawei EchoLife & OptiXstar fibre ONT modem telemetry, controls, and dashboard widgets |
| [AuthMonkey](https://github.com/hongkongkiwi-selfhosted/opnsense-os-authmonkey) | `os-authmonkey` | Self-hosted Rust identity provider and forward-auth gate for OPNsense |
| [CLIProxyAPI](https://github.com/hongkongkiwi-selfhosted/opnsense-os-cliproxyapi) | `os-cliproxyapi` | AI API gateway for OPNsense: CLIProxyAPI and CLIProxyAPIPlus variants, GUI-generated v8 config, client API keys, and OAuth login helpers |
| [Anisette v3 Server](https://github.com/hongkongkiwi-selfhosted/opnsense-os-anisette-v3-server) | `os-anisette-v3-server` | Anisette v3 Server for SideStore, LiveContainer and AltServer |
| [Proxy-Cheap Sync](https://github.com/hongkongkiwi-selfhosted/opnsense-os-proxycheap) | `os-proxycheap` | Proxy-Cheap Account Sync & Policy Routing (PF + Xray-core) |
| [RustDesk Server](https://github.com/hongkongkiwi-selfhosted/opnsense-os-rustdesk-server) | `os-rustdesk-server` | RustDesk Self-Hosted ID/Rendezvous (hbbs) & Relay (hbbr) Server |
| [RustPBX](https://github.com/hongkongkiwi-selfhosted/opnsense-os-rustpbx) | `os-rustpbx` | Lightweight SIP PBX and registrar written in Rust |
| [Stealth Tunnels](https://github.com/hongkongkiwi-selfhosted/opnsense-os-stealth-tunnels) | `os-stealth-tunnels` | VLESS+Reality, Hysteria2, AmneziaWG, Residential Exit Nodes |
| [STUN/TURN](https://github.com/hongkongkiwi-selfhosted/opnsense-os-turn) | `os-turn` | Authenticated STUN/TURN server for WebRTC signalling |
| [UniFi Frontend](https://github.com/hongkongkiwi-selfhosted/opnsense-os-unifi-frontend) | `os-unifi-frontend` | Manage an existing UniFi Network Application from OPNsense with embedded console and MCP |
| [WeChat Bridge](https://github.com/hongkongkiwi-selfhosted/opnsense-os-wechat-bridge) | `os-wechat-bridge` | Always-on WeChat (iLink) bridge with a REST and SSE API |
| [WhatsApp Bridge](https://github.com/hongkongkiwi-selfhosted/opnsense-os-whatsapp-bridge) | `os-whatsapp-bridge` | Always-on WhatsApp bridge with a REST and SSE API |
| [RouterChat](https://github.com/hongkongkiwi-selfhosted/opnsense-os-routerchat) | `os-routerchat` | On-router ChatOps assistant: chat UI + Rust daemon with rich diagrams/widgets, token savers, proxy support and reviewed, reversible OPNsense change plans |
| [Codex as API](https://github.com/hongkongkiwi-selfhosted/opnsense-os-codex-as-api) | `os-codex-as-api` | ChatGPT/Codex OAuth as an OpenAI and Anthropic compatible API server |
| [Gemini Web2API](https://github.com/hongkongkiwi-selfhosted/opnsense-os-gemini-web2api) | `os-gemini-web2api` | Gemini web to OpenAI-compatible, native Gemini and MCP API server |

Only public plugin repositories are included in `manifest.json`; private repositories are intentionally excluded. The catalog only serves plugins that have published `v*` releases (repos still in development appear automatically once they tag a release). Currently published packages include `os-authmonkey`, `os-cliproxyapi`, `os-codex-as-api`, `os-gemini-web2api`, `os-huawei-fibre-modem`, `os-rustdesk-server`, and `os-whatsapp-bridge`; check the [`pkg-catalog` release](https://github.com/hongkongkiwi-selfhosted/opnsense-packages/releases/tag/pkg-catalog) for the live asset list. The authoritative manifest lives in [`manifest.json`](manifest.json).

## Quick Start

Run as root on the firewall (ssh to your OPNsense box):

```sh
fetch -o /tmp/bootstrap.sh https://github.com/hongkongkiwi-selfhosted/opnsense-packages/releases/latest/download/bootstrap.sh && sh /tmp/bootstrap.sh
```

The script detects the firewall's `pkg` ABI (`FreeBSD:14:amd64` or
`FreeBSD:15:amd64`), writes the matching repo config + signing key, runs
`pkg update`, and lists everything available. Then open **Firmware → Plugins**
in the web UI and install like any official plugin — or from the shell:

```sh
pkg install os-rustdesk-server
```

Updates are ordinary pkg upgrades: `pkg upgrade`, or the usual firmware/updates UI flow.

### Manual installation

Prefer to do it by hand? Two files is all it takes. Use the catalog tag matching
your ABI: `pkg-catalog` for `FreeBSD:14:amd64` (OPNsense 25.x) or
`pkg-catalog-15` for `FreeBSD:15:amd64` (OPNsense 26.7+).

```sh
# 1. Repository definition (replace pkg-catalog with pkg-catalog-15 on FreeBSD 15)
fetch -o /usr/local/etc/pkg/repos/hongkongkiwi.conf \
  https://github.com/hongkongkiwi-selfhosted/opnsense-packages/releases/download/pkg-catalog/hongkongkiwi.conf

# 2. Trust our signing key (the RSA public key embedded in the catalog signatures)
mkdir -p /usr/local/etc/pkg/keys
fetch -o /usr/local/etc/pkg/keys/hongkongkiwi.pub \
  https://github.com/hongkongkiwi-selfhosted/opnsense-packages/releases/download/pkg-catalog/hongkongkiwi-public.pem

# 3. Refresh and browse
pkg update
pkg search -g --repository hongkongkiwi 'os-*'
```

To unsubscribe, delete both files (paths are printed by `bootstrap.sh`).

## How It Works

```mermaid
flowchart LR
  subgraph plugin["Plugin repo (opnsense-os-*)"]
    TAG["git tag v*"] --> REL["GitHub Release\n(dist/*.pkg)"]
  end
  subgraph catalog["opnsense-packages (this repo)"]
    DISP["repository_dispatch\npkg-published"] --> DL["Download latest\n*.pkg from every\nrepo in manifest.json"]
    CRON["Weekly schedule"] --> DL
    DL --> PKG["pkg repo\n(FreeBSD VM,\nRSA-signed catalog)"]
    PKG --> ROLL["Rolling release\npkg-catalog\n(meta.conf + data.pkg +\npackagesite, signatures embedded)"]
  end
  subgraph firewall["Your OPNsense"]
    BOOT["bootstrap.sh\n(repo conf + signing key)"] --> UPD["pkg update"]
    UPD --> GUI["Firmware → Plugins\ninstall / upgrade buttons"]
  end
  REL -- "release published" --> DISP
  ROLL -- "releases/latest/download" --> UPD
```

Why it holds together:

- **`releases/latest/download/<asset>`** is a flat, stable URL space. pkg resolves a repository as `<url>/meta.conf`, `<url>/data.pkg`, `<url>/packagesite.pkg`, `<url>/<package>.pkg` — all of which are just release assets. One rolling release *is* the repository.
- **The catalog is rebuilt from scratch** on every run: whatever each plugin's *latest* release contains is what the catalog serves. Nothing here builds plugin code; each plugin repo remains the source of truth for its own binary.
- **The GUI needs nothing custom.** OPNsense's `FirmwareController` merges remote catalogs from every enabled repo and lists anything named `os-*` in the Plugins tab.

## For Plugin Maintainers

### Releasing (existing plugins)

Nothing changes: tag `v*` and your existing workflow publishes `dist/*.pkg` as it does today. To make the catalog refresh *immediately*, your release job notifies this repo (the weekly schedule is the fallback):

```yaml
      - name: Notify opnsense-packages catalog
        if: startsWith(github.ref, 'refs/tags/v')
        env:
          PACKAGES_TOKEN: ${{ secrets.PACKAGES_TOKEN }}
        run: |
          if [ -z "$PACKAGES_TOKEN" ]; then
            echo "PACKAGES_TOKEN not set; catalog refreshes on the weekly schedule."
            exit 0
          fi
          curl -fsSL -X POST \
            -H "Authorization: Bearer $PACKAGES_TOKEN" \
            -H "Accept: application/vnd.github+json" \
            https://api.github.com/repos/hongkongkiwi-selfhosted/opnsense-packages/dispatches \
            -d '{"event_type":"pkg-published"}'
```

`PACKAGES_TOKEN` is a fine-grained PAT scoped to **only** `opnsense-packages` with **Contents: Read and write** permission (that is what `repository_dispatch` requires). Classic PATs with `repo` scope also work but are broader than needed. All plugin repos in the org already carry this step.

### Adding a new plugin

1. Repo follows the org layout: `Makefile` (`PLUGIN_NAME=os-…`), `pkg-descr`, `scripts/build-pkg.sh`, and a release workflow that attaches `dist/*.pkg` to a `v*` release. Copy [`opnsense-os-rustdesk-server`](https://github.com/hongkongkiwi-selfhosted/opnsense-os-rustdesk-server) as the reference.
2. Add the notify step above to the release job.
3. Append an entry to [`manifest.json`](manifest.json) (`repo`, `package`, `description`).
4. Run the [**Package Catalog**](https://github.com/hongkongkiwi-selfhosted/opnsense-packages/actions/workflows/catalog.yml) workflow once (Actions → Package Catalog → Run) — done; it is now in the catalog forever after.

## Security

- The catalog is **cryptographically signed**: `pkg repo dist rsa:signing_key.pem` embeds RSA-4096 signatures inside the `data.pkg` and `packagesite.pkg` archives. Clients verify with `signature_type: "PUBKEY"` against the published `hongkongkiwi-public.pem` — a tampered catalog fails `pkg update` loudly. (End-to-end client verification in a fresh FreeBSD 14.2 VM is provided by the manual [Bootstrap verification](.github/workflows/bootstrap-verify.yml) workflow.)
- The signing key's public fingerprint is **`9a32fb8d2ce81a10553ca29acf979f209464f98833090d81223ab4ea565ce727`**. Verify the `hongkongkiwi-public.pem` you install against it: `openssl rsa -pubin -in hongkongkiwi-public.pem -outform DER | openssl sha256`.
- The private key lives in the `PKG_SIGNING_KEY` GitHub Actions secret (base64-encoded) and is **never committed**. The maintainer holds a backup at `.signing/signing_key.pem` (git-ignored) — **back this up to secure offline storage**; losing it means rotating the key and re-bootstrapping clients.
- **Key rotation:** generate a new key, update `PKG_SIGNING_KEY`, and republish `hongkongkiwi-public.pem` (the catalog workflow derives it automatically). Clients need the new `hongkongkiwi.pub` before their next `pkg update` — announce it.

## Compatibility

- **OPNsense 25.1 and later** — catalogs use the pkg 2.x layout (zstd, embedded signatures). pkg 1.x-based 24.x cannot read them (24.x is EOL anyway).
- **FreeBSD 14 and 15 `amd64` ABIs** — `pkg` requires every package in a
  repository to match the client ABI, so two signed catalogs are published:
  `pkg-catalog` collects `FreeBSD:14:amd64` packages (OPNsense 25.x) and
  `pkg-catalog-15` collects `FreeBSD:15:amd64` packages (OPNsense 26.7+).
  `bootstrap.sh` selects the matching catalog from `pkg config ABI`. Each plugin
  repo builds on the FreeBSD release matching its target ABI; unsupported or
  other-ABI packages are skipped from that catalog.
- x86-64 only. ARM builds would need per-ABI catalogs; not supported today.

## Troubleshooting

<details>
<summary><code>pkg update</code> fails with a signature error (<code>No signature found</code> / <code>bad signature</code>)</summary>

The installed key does not match the catalog signature. Make sure `/usr/local/etc/pkg/keys/hongkongkiwi.pub` matches the current `hongkongkiwi-public.pem` release asset (fingerprint check in [Security](#security)), then re-run `pkg update`. If the key was rotated recently, re-run `bootstrap.sh`.
</details>

<details>
<summary>Plugins don't appear in Firmware → Plugins</summary>

Run `pkg update` manually and check for errors. The GUI only re-reads the catalog when pkg's cache refreshes (opening the Firmware page triggers it). Verify the repo is enabled: `pkg -vv | grep -A4 hongkongkiwi`.
</details>

<details>
<summary><code>404</code> from <code>releases/latest/download/...</code></summary>

The rolling release is missing or not marked *latest*. Check the [pkg-catalog release](https://github.com/hongkongkiwi-selfhosted/opnsense-packages/releases/tag/pkg-catalog) exists, is not a draft/pre-release, and re-run the catalog workflow.
</details>

<details>
<summary><code>pkg install</code> rejects a package (ABI / architecture mismatch)</summary>

The package was built for a different ABI than your firewall reports (`opnsense-version -v` / `pkg config abi`). This repo republishes whatever the plugin repo built — the fix belongs in the plugin repo's builder, not here. Open an issue on that plugin.
</details>

<details>
<summary>A plugin update isn't showing up</summary>

Catalog rebuilds trigger on each plugin release (instant with `PACKAGES_TOKEN`, otherwise within a week). Check the [latest catalog workflow run](https://github.com/hongkongkiwi-selfhosted/opnsense-packages/actions/workflows/catalog.yml) and force one if needed; then `pkg update && pkg upgrade`.
</details>

---

## Repositories

- Organization: [`hongkongkiwi-selfhosted`](https://github.com/hongkongkiwi-selfhosted) — home of all plugins and tooling.
- Plugins: [`hongkongkiwi-selfhosted/opnsense-os-*` and `opnsense-*`](https://github.com/orgs/hongkongkiwi-selfhosted/repositories) — one public repo per plugin, each with its own CI, releases and documentation.
- This repo: catalog aggregation, signing, bootstrap tooling and this listing. Issues about *a specific plugin* belong on that plugin's repo; issues about installation or the catalog belong here.

## License

BSD-2-Clause — see [LICENSE](LICENSE).
