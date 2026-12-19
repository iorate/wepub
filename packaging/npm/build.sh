#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 3 ]]; then
  echo "Usage: $0 <version> <archives-dir> <out-dir>" >&2
  exit 1
fi
version="$1"
archives="$2"
out="$3"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$here/../.."

platforms=(
  "linux x64 x86_64-unknown-linux-gnu"
  "linux arm64 aarch64-unknown-linux-gnu"
  "darwin x64 x86_64-apple-darwin"
  "darwin arm64 aarch64-apple-darwin"
  "win32 x64 x86_64-pc-windows-msvc"
)

mkdir -p "$out"
optional='{}'
for platform in "${platforms[@]}"; do
  read -r os cpu triple <<< "$platform"
  name="@iorate/wepub-$os-$cpu"
  dir="$out/wepub-$os-$cpu"
  mkdir "$dir"
  if [[ "$os" == win32 ]]; then
    unzip -q "$archives/wepub-v$version-$triple.zip" wepub.exe -d "$dir"
  else
    tar -xzf "$archives/wepub-v$version-$triple.tar.gz" -C "$dir" wepub
  fi
  cp "$root/LICENSE-MIT" "$root/LICENSE-APACHE" "$dir/"
  # Without libc, npm would install a glibc binary on a musl system too, where
  # running it fails with a misleading "not found". With it, npm skips the
  # package there and the launcher reports it as missing.
  jq --arg name "$name" --arg version "$version" --arg os "$os" --arg cpu "$cpu" '
    {
      $name,
      $version,
      description: "The \($os)-\($cpu) binary of \(.name)",
      license,
      repository,
      homepage,
      engines,
      os: [$os],
      cpu: [$cpu]
    }
    + if $os == "linux" then {libc: ["glibc"]} else {} end
  ' "$here/main.json" > "$dir/package.json"
  optional="$(jq --arg name "$name" --arg version "$version" '.[$name] = $version' <<< "$optional")"
done

main="$out/wepub"
mkdir -p "$main/bin"
cp "$here/wepub" "$main/bin/"
cp "$root/README.md" "$root/LICENSE-MIT" "$root/LICENSE-APACHE" "$main/"
jq --arg version "$version" --argjson optional "$optional" \
  '{name, $version} + . + {optionalDependencies: $optional}' \
  "$here/main.json" > "$main/package.json"
