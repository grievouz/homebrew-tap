#!/usr/bin/env bash
# Bump a cask to the latest stable GitHub release of its upstream repo.
#
# Usage: bump-cask.sh <cask> <owner/repo> <key>=<asset> [<key>=<asset> ...]
#   key:   which sha256 to set: "sha256" (single-arch cask), "arm" or "intel"
#   asset: release asset file name, with {version} standing in for the version
#
# Prints the new version on stdout if the cask changed, nothing otherwise.
set -euo pipefail

cask="$1" repo="$2"
shift 2
file="Casks/${cask}.rb"

tag="$(gh api "repos/${repo}/releases/latest" --jq .tag_name)"
version="${tag#v}"
current="$(sed -nE 's/^  version "([^"]+)"$/\1/p' "$file")"

if [[ -z "$current" ]]; then
  echo "could not read version from ${file}" >&2
  exit 1
fi
if [[ "$version" == "$current" ]]; then
  echo "${cask}: up to date (${current})" >&2
  exit 0
fi
echo "${cask}: ${current} -> ${version}" >&2

assets="$(gh api "repos/${repo}/releases/tags/${tag}" --jq '.assets[] | "\(.name) \(.digest // "")"')"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

for pair in "$@"; do
  key="${pair%%=*}"
  name="${pair#*=}"
  name="${name//\{version\}/${version}}"

  digest="$(awk -v n="$name" '$1 == n { print $2 }' <<<"$assets")"
  if [[ -z "$(awk -v n="$name" '$1 == n' <<<"$assets")" ]]; then
    echo "${cask}: release ${tag} has no asset ${name}" >&2
    exit 1
  fi
  if [[ "$digest" == sha256:* ]]; then
    sha="${digest#sha256:}"
  else
    gh release download "$tag" -R "$repo" -p "$name" -D "$tmp" --clobber
    sha="$(shasum -a 256 "${tmp}/${name}" | cut -d' ' -f1)"
  fi

  case "$key" in
    sha256) SHA="$sha" perl -pi -e 's/^(  sha256 )"[0-9a-f]{64}"/$1"$ENV{SHA}"/' "$file" ;;
    arm | intel) SHA="$sha" KEY="$key" perl -pi -e 's/(\Q$ENV{KEY}\E: +)"[0-9a-f]{64}"/$1"$ENV{SHA}"/' "$file" ;;
    *)
      echo "unknown key ${key}" >&2
      exit 1
      ;;
  esac
  grep -q "$sha" "$file" || { echo "${cask}: failed to write ${key} sha256" >&2; exit 1; }
done

VERSION="$version" perl -pi -e 's/^  version "[^"]+"$/  version "$ENV{VERSION}"/' "$file"
ruby -c "$file" >/dev/null
echo "$version"
