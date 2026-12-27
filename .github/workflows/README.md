# The tap's release workflow

Only release a tool at the owner's request. Whoever the owner asks dispatches
`release.yml` in `sunfmin/homebrew-tap`. For a command-line tool, use its own
`packaging/release.sh`.

`release.yml` is the one place in sunfmin's tools that signs a release: the
Developer ID identity and the App Store Connect key are secrets of this repo
only (a personal account has no account-wide secrets). A tool repo builds; this
workflow signs, notarizes and publishes. First used by slimfit (sunfmin/slimfit
ADR 0013), after sunfmin/mytokens ADR-0017.

## AdminPilot

For a published source tag matching the app's version, run
`gh workflow run release.yml -R sunfmin/homebrew-tap -f repo=adminpilot -f tag=vX.Y.Z`.
Add `-f app_check=true` for a build check without signing or publishing.
The app job tests and builds a universal AdminPilot.app and adminpilot.rb on a
read-only runner. Only the release job uses the signing credentials. It signs
the bundle, submits a ZIP, requires Accepted, staples and validates the ticket,
and checks Gatekeeper. The tap release holds a new ZIP with the ticket inside.

The workflow pushes `release/adminpilot-vX.Y.Z` with the final ZIP's SHA-256
in the Cask. The Cask check runs on pull requests that change
`Casks/adminpilot.rb`. It installs the Cask, verifies the downloaded app and
apsudo, then uninstalls both. Existing release assets stay immutable.

## The command-line tool contract

1. **The tool repo builds.** A public repo `sunfmin/<repo>` has
   `packaging/release.sh build <vX.Y.Z> <outdir>`. It builds
   `aarch64-apple-darwin` and `x86_64-apple-darwin` with the tag's version
   stamped, `lipo -create`s them, and leaves in `<outdir>`:
   - the universal binaries, each of which `--version` says the tag's version;
   - the formula `<repo>.rb`, with `url "@URL@"` and `sha256 "@SHA256@"` for
     this workflow to fill in, and no `depends_on arch`.

   A tool no Mac can build for Intel (tide-cli: moon's runtime ships for arm64
   only) is **arm64-only**: it builds `aarch64-apple-darwin` alone, its
   binaries hold `arm64`, and its formula carries `depends_on arch: :arm64`.
   Its release script passes `archs=arm64`. The default is universal.

   It signs nothing and needs no secret. The release script and the gate's dry
   run use the same `build`, so the gate checks the build that is released.
2. **This tap signs and publishes.** `release.yml`, run by `workflow_dispatch`
   with inputs `repo`, `tag` and `archs` (`x86_64 arm64`, the default, or
   `arm64`; its run is named `<repo> <tag>`), on a GitHub-hosted macOS runner;
   what differs by `archs` is in `arch.sh`, tested by `arch_test.sh` on every
   change here:
   - checks out `sunfmin/<repo>` at `refs/tags/<tag>` (public: no token) and
     runs its `packaging/release.sh build`; for `arm64`, refuses a formula
     without `depends_on arch: :arm64`;
   - imports `DEVELOPER_ID_P12_BASE64` / `DEVELOPER_ID_P12_PASSWORD` into a
     keychain of its own under `RUNNER_TEMP`;
   - signs every Mach-O file the build left: `codesign --sign "Developer ID
     Application: FENGMIN SUN (HL27PWAKDF)" --options runtime --timestamp`;
   - notarizes them: `xcrun notarytool submit <zip> --wait` with `ASC_KEY_ID` /
     `ASC_ISSUER_ID` / `ASC_KEY_P8_BASE64`, the `.p8` written mode 600 under
     `RUNNER_TEMP`;
   - verifies: `lipo -archs` is `archs`, `codesign --verify --strict`
     passes, `codesign -dv` shows the Developer ID authority and
     `flags=0x10000(runtime)`, and the notary status is `Accepted`;
   - removes the keychain and the key in an `if: always()` step;
   - packages `<repo>-<X.Y.Z>-macos-universal.tar.gz` (for `arm64`,
     `<repo>-<X.Y.Z>-macos-arm64.tar.gz`), creates (or clobbers the
     asset of) the release `<repo>-v<X.Y.Z>`, fills in the formula's url and
     sha256, and commits `Formula/<repo>.rb`, all with this repo's own
     `GITHUB_TOKEN`.
3. **Dispatch from the tool repo.** Run the tool's release command, for
   example `packaging/release.sh cut <vX.Y.Z>`.
   - The script builds once on the host and pushes the tag to origin only if
     the build passes.
   - It runs `gh workflow run release.yml -R sunfmin/homebrew-tap -f repo=<repo> -f tag=<tag>`
     with `-f archs=arm64` for an arm64-only tool.
   - It waits with a timeout for the newest run named `<repo> <tag>`, ignoring
     runs that existed before dispatch. On failure it exits with an error and prints
     `gh run view <id> -R sunfmin/homebrew-tap --log-failed`.

   A release that succeeds keeps its tag on origin. One that fails takes away
   the tag it pushed, unless its run may still publish that version.
   The host needs no signing secrets or tap token.

## Adding a tool

Give the tool a `packaging/release.sh build` as above and a release command
that dispatches this workflow. The first run replaces `Formula/<repo>.rb`.

## When the certificate is renewed

The Developer ID Application certificate expires 2027-02-01. Export the new one
with its private key as a `.p12` and replace `DEVELOPER_ID_P12_BASE64` and
`DEVELOPER_ID_P12_PASSWORD` here; nothing else changes.

## The README's table

`README.md`'s table of formulae is generated by `readme.sh` from each
formula's and cask's own `desc` (and its `disable!` / `deprecate!` reason):
the formula is the one home of its description. `release.yml` and
`retire.yml` write it in the same commit as the formula they push;
`readme.yml` writes it after any other push to main that changes a formula
or a cask (a tool's own release bot, a hand). Never edit the rows by hand.

## Retiring a tool

When a tool's repository is archived, its formula is disabled, not deleted:
whoever installed it is told why, and a reader of the tap (rolesmith) sees
it offline:

    gh workflow run retire.yml -R sunfmin/homebrew-tap -f name=<formula>

`retire.sh` writes `disable! date: "<today>", because: "its repository is
archived"` (another reason with `-f because=…`; the default one is refused
unless `sunfmin/<name>` is archived), the README is regenerated, and both
are pushed as a release's formula is. The run's token cannot read a private
repository: for one, see it archived yourself (`gh repo view sunfmin/<name>
--json isArchived`) and add `-f checked=true`. Where the run can read the
repository, its own answer decides, checked or not (`archived.sh`). Undo: delete the `disable!` line in a
commit here.

## Linux archives in Tide formulas

Tide formulas can also declare Linux arm64 and x86_64 URLs under the
tool's own tagged GitHub release. The signed macOS archive still comes
from the tap. `linux.sh` fills `@LINUX_ARM64_SHA256@` and
`@LINUX_X86_64_SHA256@` only after both downloads match the release's
`SHA256SUMS`. Formulas without these placeholders pass through unchanged.
The AtomGit mirror rewrites both origins and checks each archive against
its own hash.

## Docfit, Slimfit and Truefit

For these three tools, `release.yml` also calls `fit.yml` at the tool's
tag. Read-only jobs test and package the CLI on Linux x86_64, Linux
arm64 and Windows x64. The signing job downloads the three archives
and checks each recorded source commit against its own checkout.
`fit-formula.sh` fills the two Linux hashes in the formula and writes
`SOURCE.txt` and `SHA256SUMS` for the tap release. Each archive contains
one executable at its root. Scoop uses the Windows ZIP and checksums.
The tool repositories also call the build workflow to test pull requests.
