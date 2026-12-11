#!/usr/bin/env sh
# Soundify Gradle bootstrap launcher.
# This is intentionally a bootstrap script, not the official Gradle Wrapper JAR.
set -eu

GRADLE_VERSION="8.12"
GRADLE_HOME_BASE="${GRADLE_USER_HOME:-${HOME:-$PWD}/.gradle}/wrapper/dists/soundify-bootstrap"
GRADLE_DIR="$GRADLE_HOME_BASE/gradle-$GRADLE_VERSION"
GRADLE_BIN="$GRADLE_DIR/bin/gradle"

if command -v gradle >/dev/null 2>&1; then
    GLOBAL_VERSION="$(gradle --version 2>/dev/null | sed -n 's/^Gradle //p' | head -n 1 || true)"
    if [ "$GLOBAL_VERSION" = "$GRADLE_VERSION" ]; then
        exec gradle "$@"
    fi
fi

if [ ! -x "$GRADLE_BIN" ]; then
    mkdir -p "$GRADLE_HOME_BASE"
    ARCHIVE="$GRADLE_HOME_BASE/gradle-$GRADLE_VERSION-bin.zip"
    URL="https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip"

    if command -v curl >/dev/null 2>&1; then
        curl --fail --location --retry 2 --connect-timeout 15 "$URL" --output "$ARCHIVE"
    elif command -v wget >/dev/null 2>&1; then
        wget -O "$ARCHIVE" "$URL"
    else
        echo "ERROR: curl or wget is required to download Gradle $GRADLE_VERSION." >&2
        exit 1
    fi

    if ! command -v unzip >/dev/null 2>&1; then
        echo "ERROR: unzip is required to extract Gradle $GRADLE_VERSION." >&2
        exit 1
    fi
    unzip -q -o "$ARCHIVE" -d "$GRADLE_HOME_BASE"
fi

if [ ! -x "$GRADLE_BIN" ]; then
    echo "ERROR: Gradle bootstrap did not produce $GRADLE_BIN." >&2
    exit 1
fi
exec "$GRADLE_BIN" "$@"
