![DAQiFi Homebrew Tap: the DAQiFi app on your Mac with one command](.github/images/readme-banner.webp)

# DAQiFi Homebrew Tap

[![App release](https://img.shields.io/github/v/release/daqifi/daqifi-app?style=flat-square&label=DAQiFi&color=0083B7)](https://github.com/daqifi/daqifi-app/releases/latest)
[![macOS: 14 or later](https://img.shields.io/badge/macOS-14%20or%20later-0083B7?style=flat-square)](#install)

**[The app](https://github.com/daqifi/daqifi-app)** · **[Report a problem](https://github.com/daqifi/daqifi-app/issues)** · **[daqifi.com](https://daqifi.com/)**

Installs the [DAQiFi app](https://github.com/daqifi/daqifi-app) with [Homebrew](https://brew.sh/). The app shows, records
and analyzes the signals of DAQiFi Nyquist data acquisition devices.

## Install

```bash
brew install --cask daqifi/tap/daqifi
```

It needs macOS 14 (Sonoma) or later, on Apple silicon or Intel. The app is signed by DAQiFi, LLC and notarized by Apple,
so it opens with no Gatekeeper warning.

## Update

The app updates itself: **Settings > Updates** shows the version and offers new releases. For that reason, `brew upgrade`
leaves an installed copy alone. To make Homebrew install the newest version:

```bash
brew upgrade --cask --greedy daqifi
```

## Uninstall

```bash
brew uninstall --cask daqifi
```

This keeps your recordings, settings and logs, which are in `~/Library/Application Support/DAQiFi`. To move them to the
Trash too, add `--zap`. Back up your recordings first.

If you used `--zap` by mistake, do not empty the Trash: drag the `DAQiFi` folder from there back to
`~/Library/Application Support`.

## How this tap stays current

A [workflow](.github/workflows/bump.yml) runs every day. When the app has a newer stable release with both macOS zips, it
sets the cask to that version and to the SHA-256 digests that GitHub records for the zips. Before it commits, it runs
`brew audit --online`, which downloads both zips and compares them, and installs the app on macOS to check that Gatekeeper
accepts it.

## The DAQiFi family

| Project | What it is |
| --- | --- |
| [DAQiFi App](https://github.com/daqifi/daqifi-app) | See, record and analyze live signals on Windows, macOS, Linux, Android and iOS |
| [DAQiFi Live](https://github.com/daqifi/daqifi-live) | The same signals in a web page, with nothing to install: [live.daqifi.com](https://live.daqifi.com/) |
| [DAQiFi Monitor](https://github.com/daqifi/daqifi-monitor) | Long recordings on the device, collected for you and readable from anywhere (beta) |
| [DAQiFi Core](https://github.com/daqifi/daqifi-core) | The .NET SDK, and an MCP server for AI assistants |
| [DAQiFi Python](https://github.com/daqifi/daqifi-python-core) | The Python library, with notebooks, Home Assistant and Node-RED |
| [DAQiFi for LabVIEW](https://github.com/daqifi/daqifi-labview) | A module for the Python Node, and VIs |
| [DAQiFi for MATLAB](https://github.com/daqifi/daqifi-matlab) | A MATLAB package to read, record and stream, and to open recordings (beta) |
| [Nyquist Firmware](https://github.com/daqifi/daqifi-nyquist-firmware) | The firmware that runs on every Nyquist |
| [Nyquist Hardware](https://github.com/daqifi/daqifi-nyquist-hardware) | Open schematics |

---

Made by [DAQiFi](https://daqifi.com/) · [Contact](https://daqifi.com/contact-us/) · The app is open source under the [MIT license](https://github.com/daqifi/daqifi-app/blob/main/LICENSE)
