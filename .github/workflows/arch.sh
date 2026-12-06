#!/bin/sh
# What a release holds, by release.yml's input `archs` (README.md here is the
# contract): `x86_64 arm64`, one universal binary, the default; or `arm64`,
# Apple silicon only, for a tool no Mac can build for Intel.
#
#   arch.sh env <archs>                the lines release.yml appends to
#                                      GITHUB_ENV: PLATFORM, the archive's
#                                      platform word (`universal` or `arm64`)
#   arch.sh formula <archs> <formula>  exit 0 if the formula fits the archs:
#                                      an arm64-only one carries
#                                      `depends_on arch: :arm64`
set -eu

usage() {
    echo "usage: arch.sh env <archs> | formula <archs> <formula>" >&2
    exit 2
}

archs=${2:-}
case "$archs" in
"x86_64 arm64") platform=universal ;;
arm64) platform=arm64 ;;
*)
    echo "::error::archs '$archs' is neither 'x86_64 arm64' nor 'arm64'"
    exit 1
    ;;
esac

case "${1:-}" in
env)
    [ $# -eq 2 ] || usage
    echo "PLATFORM=$platform"
    ;;
formula)
    [ $# -eq 3 ] || usage
    [ "$platform" = universal ] && exit 0
    grep -Eq '^[[:space:]]*depends_on arch: :arm64[[:space:]]*$' "$3" || {
        echo "::error::$3 has no 'depends_on arch: :arm64', which an arm64-only release needs"
        exit 1
    }
    ;;
*) usage ;;
esac
