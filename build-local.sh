#!/usr/bin/env bash
# Builds on the user's own computer. Include the official release notices for distribution.
set -euo pipefail
umask 077
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
: "${APKTOOL_JAR:?Set APKTOOL_JAR to the absolute path of apktool 2.11.1}"
: "${ANDROID_HOME:?Set ANDROID_HOME to your Android SDK directory}"
: "${KEYSTORE:?Set KEYSTORE to the absolute path of your own signing keystore}"
: "${KEY_ALIAS:=limit-widget}"
tools="$ANDROID_HOME/build-tools/35.0.1"
[[ -r "$APKTOOL_JAR" && -r "$KEYSTORE" && -x "$tools/apksigner" && -x "$tools/zipalign" ]] || {
    echo 'Check APKTOOL_JAR, KEYSTORE and Android SDK Build Tools 35.0.1.' >&2
    exit 1
}
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT
base='codex-app-server-aarch64-unknown-linux-musl'
archive_sha='14985dc943510244af525d94217615dbf343669d87d2f234155c1b692a6adf57'
binary_sha='36ad23715f073b10e8f94a232cf2f87209ed561e8900e9107b2887026961ff12'
apktool_sha='56d59c524fc764263ba8d345754d8daf55b1887818b15cd3b594f555d249e2db'
printf '%s  %s\n' "$apktool_sha" "$APKTOOL_JAR" | sha256sum --check --status || {
    echo 'Apktool checksum mismatch.' >&2
    exit 1
}
cp -R "$root/android" "$tmp/android"
mkdir -p "$tmp/framework" "$tmp/android/lib/arm64-v8a"
if [[ -n "${NOTICE_ARCHIVE:-}" ]]; then
    printf '%s  %s\n' '83116b388b1a8edeef4e085cf718df2a33b0ee4fd8744057ae41947f9ebfb571' "$NOTICE_ARCHIVE" | sha256sum --check --status || {
        echo 'Release notices archive checksum mismatch.' >&2
        exit 1
    }
    cp -- "$NOTICE_ARCHIVE" "$tmp/android/assets/licenses/Third-Party-Notices.zip"
fi
if [[ -n "${CODEX_ARCHIVE:-}" ]]; then
    cp -- "$CODEX_ARCHIVE" "$tmp/codex.tar.gz"
else
    curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
        --connect-timeout 15 --max-time 300 --retry 2 --output "$tmp/codex.tar.gz" \
        "https://github.com/openai/codex/releases/download/rust-v0.179.0/$base.tar.gz"
fi
printf '%s  %s\n' "$archive_sha" "$tmp/codex.tar.gz" | sha256sum --check --status || {
    echo 'Official Codex archive checksum mismatch.' >&2
    exit 1
}
lib="$tmp/android/lib/arm64-v8a/libcodex_local.so"
tar -xOzf "$tmp/codex.tar.gz" -- "$base" >"$lib"
printf '%s  %s\n' "$binary_sha" "$lib" | sha256sum --check --status || {
    echo 'Codex executable checksum mismatch.' >&2
    exit 1
}
java -jar "$APKTOOL_JAR" b -p "$tmp/framework" "$tmp/android" -o "$tmp/unsigned.apk"
"$tools/zipalign" -P 16 -f 4 "$tmp/unsigned.apk" "$tmp/aligned.apk"
sign=(--ks "$KEYSTORE" --ks-key-alias "$KEY_ALIAS")
if [[ -n "${KEY_PASS:-}" ]]; then sign+=(--ks-pass env:KEY_PASS); fi
"$tools/apksigner" sign "${sign[@]}" --out "$tmp/Limit-Widget-Local.apk" "$tmp/aligned.apk"
"$tools/apksigner" verify "$tmp/Limit-Widget-Local.apk"
mkdir -p "$root/dist"
cp -- "$tmp/Limit-Widget-Local.apk" "$root/dist/Limit-Widget-Local.apk"
printf 'Built and verified %s\n' "$root/dist/Limit-Widget-Local.apk"
