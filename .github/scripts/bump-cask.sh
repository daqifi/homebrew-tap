#!/usr/bin/env bash
# Sets Casks/daqifi.rb to the latest STABLE release of daqifi/daqifi-app.
#
# "Latest" is GitHub's latest release: never a draft and never a pre-release. The SHA-256 of
# each zip comes from the digest that GitHub records for the release asset, so nothing is
# downloaded here. The macOS job then checks the result with `brew audit --online`, which
# downloads both zips and compares them with these values.
#
# Output (to $GITHUB_OUTPUT when it is set): bump=true|false, version=<x.y.z>.
set -euo pipefail

cask="Casks/daqifi.rb"
repo="daqifi/daqifi-app"
out="${GITHUB_OUTPUT:-/dev/stdout}"

release_json="$(gh api "repos/${repo}/releases/latest")"
tag="$(jq -r .tag_name <<<"${release_json}")"
version="${tag#v}"
current="$(sed -n 's/^  version "\(.*\)"$/\1/p' "${cask}")"

if [[ ! "${version}" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "::error::Latest release tag '${tag}' is not vX.Y.Z."
  exit 1
fi
if [[ "${version}" == "${current}" ]]; then
  echo "The cask already has ${current}."
  echo "bump=false" >>"${out}"
  exit 0
fi

digest_of() {
  jq -r --arg n "$1" '.assets[] | select(.name == $n) | .digest // empty' <<<"${release_json}" \
    | sed 's/^sha256://'
}
arm="$(digest_of "DAQiFi-${version}-osx-arm64.zip")"
intel="$(digest_of "DAQiFi-${version}-osx-x64.zip")"

for d in "${arm}" "${intel}"; do
  if [[ ! "${d}" =~ ^[0-9a-f]{64}$ ]]; then
    # A stable release without both macOS zips. Do not publish half a cask.
    echo "::warning::Release ${tag} does not have both macOS zips with a SHA-256 digest. The cask stays at ${current}."
    echo "bump=false" >>"${out}"
    exit 0
  fi
done

sed -i.bak \
  -e "s/^  version \".*\"$/  version \"${version}\"/" \
  -e "s/^  sha256 arm:   \"[0-9a-f]*\",$/  sha256 arm:   \"${arm}\",/" \
  -e "s/^         intel: \"[0-9a-f]*\"$/         intel: \"${intel}\"/" \
  "${cask}"
rm -f "${cask}.bak"

if ! grep -q "version \"${version}\"" "${cask}" || ! grep -q "${arm}" "${cask}" || ! grep -q "${intel}" "${cask}"; then
  echo "::error::The cask was not changed as expected."
  exit 1
fi
echo "Cask set from ${current} to ${version}."
echo "bump=true" >>"${out}"
echo "version=${version}" >>"${out}"
