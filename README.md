# DAQiFi Homebrew tap

Installs [DAQiFi](https://www.daqifi.com/), the desktop app for DAQiFi Nyquist data-acquisition
devices, on macOS 14 (Sonoma) or later, on Apple silicon or Intel.

```bash
brew install --cask daqifi/tap/daqifi
```

The app is signed with the DAQiFi, LLC Developer ID and notarized by Apple, so it opens with no
Gatekeeper warning.

## Updates

The app updates itself: Settings > Updates shows the version and offers new releases. The cask
says `auto_updates true`, so `brew upgrade` does not replace an installed copy. To make Homebrew
install the newest version again, use `brew upgrade --cask --greedy daqifi`.

## Uninstall

```bash
brew uninstall --cask daqifi
```

To also remove your recordings, settings and logs (`~/Library/Application Support/DAQiFi`), add
`--zap`. It moves them to the Trash, so back up your recordings first. If you used `--zap` by
mistake, do not empty the Trash: drag the `DAQiFi` folder from the Trash back to
`~/Library/Application Support`.

## How this tap is kept current

`Bump cask` (`.github/workflows/bump.yml`) runs every day. When
[daqifi/daqifi-app](https://github.com/daqifi/daqifi-app) has a newer stable release with both
macOS zips, it sets the cask to that version and the SHA-256 digests that GitHub records for the
zips. Before it commits, it runs `brew audit --online` (which downloads both zips and compares
them) and installs the app on macOS to check that Gatekeeper accepts it.

Source, issues and releases: [daqifi/daqifi-app](https://github.com/daqifi/daqifi-app).
The app is open source under the MIT License.
