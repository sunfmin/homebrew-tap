# The tap's release workflow

Each night `sendoff nightly run` releases every command-line tool that has new
commits and tracks a `sendoff.toml`; `sendoff nightly --help` says when and how.
In the daytime, only release a tool at the owner's request:

- a tool with a `sendoff.toml`: `sendoff plan`, then `sendoff run`
  (`sendoff --help`);
- a command-line tool without one: its own `packaging/release.sh`;
- AdminPilot, an app: dispatch `release.yml` as below.

`release.yml` is the one entry to a release of sunfmin's tools. It publishes,
and has the private repository `sunfmin/tap-signer` build, sign and notarize on
the owner's own Mac. The Developer ID identity and the App Store Connect key are
secrets of that repository only. This one is public, so it never gets a
self-hosted runner: a stranger's pull request could run code on it.

## AdminPilot

For a published source tag matching the app's version, run
`gh workflow run release.yml -R sunfmin/homebrew-tap -f repo=adminpilot -f tag=vX.Y.Z`.
Add `-f app_check=true` for a build check without signing or publishing.
The signer builds and tests AdminPilot.app, signs and notarizes it, staples the
ticket and checks Gatekeeper. Its artifact holds
`adminpilot-X.Y.Z-macos-universal.zip` with the app, and `adminpilot.rb`, in
place of a tool's archive and formula. `signer.sh check` looks for the ticket
inside.

The workflow pushes `release/adminpilot-vX.Y.Z` with the final ZIP's SHA-256
in the Cask. The Cask check runs on pull requests that change
`Casks/adminpilot.rb`. It installs the Cask, verifies the downloaded app and
apsudo, then uninstalls both. Existing release assets stay immutable:
a run again after the ZIP was published writes the Cask of that ZIP.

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
   Its release is dispatched with `archs=arm64`, which `sendoff` takes from
   `archs` in the tool's `sendoff.toml`. The default is universal.

   It signs nothing and needs no secret. The release script and the gate's dry
   run use the same `build`, so the gate checks the build that is released.
2. **The signer builds and signs, this tap publishes.** `release.yml`, run by
   `workflow_dispatch` with inputs `repo`, `tag` and `archs` (`x86_64 arm64`,
   the default, or `arm64`; its run is named `<repo> <tag>`), on a
   GitHub-hosted Linux runner. What differs by `archs` is in `arch.sh`. It
   - has `signer.sh sign` dispatch `sign.yml` in `sunfmin/tap-signer` with the
     same three inputs, wait for its run and download its artifact `signed`:
     `<repo>-<X.Y.Z>-macos-universal.tar.gz` (for `arm64`,
     `<repo>-<X.Y.Z>-macos-arm64.tar.gz`) with the signed Mach-O files at its
     root, `<repo>.rb` as the build left it, and `SOURCE`, the full commit
     that was built. How it builds, signs, notarizes and verifies is in that
     repository's README;
   - gives up on a run no machine takes in 40 minutes, and on any run after 50,
     and says which with the run's link. `signer.sh stop` then cancels a run
     that never started;
   - has `signer.sh check` refuse another name, another commit than the tag's
     now, a formula without its placeholders (for `arm64`, without
     `depends_on arch: :arm64`), other architectures, and a file whose
     signature is not by our team, not over its contents or without the
     hardened runtime (`macho.rb`). Linux cannot tell that Apple issued the
     certificate and has not revoked it, nor that the file is notarized: the
     signer's `codesign` and `notarytool` do;
   - creates (or clobbers the assets of) the release `<repo>-v<X.Y.Z>`, fills
     in the formula's url and sha256, and commits `Formula/<repo>.rb`, all with
     this repo's own `GITHUB_TOKEN`.

   A failed run can be run again (`gh run rerun`), before or after its asset was
   published: it has the tag signed anew and replaces the asset.
3. **`sendoff` tags and dispatches.** It runs
   `gh workflow run release.yml -R sunfmin/homebrew-tap -f repo=<repo> -f tag=<tag>`,
   with `-f archs=arm64` for an arm64-only tool. What it does before and after,
   and when it takes a failed release's tag away, is in `sendoff run --help`.
   A tool without a `sendoff.toml` that is signed here dispatches the workflow
   from its own `packaging/release.sh`.
   The host needs no signing secrets or tap token.

## Adding a tool

Give the tool a `packaging/release.sh build` as above and a `sendoff.toml`
(`sendoff help repository`). The first run replaces `Formula/<repo>.rb`.

## When the certificate is renewed

The Developer ID Application certificate expires 2027-02-01. Export the new one
with its private key as a `.p12` and replace `DEVELOPER_ID_P12_BASE64` and
`DEVELOPER_ID_P12_PASSWORD` in `sunfmin/tap-signer`; nothing changes here unless
the team does (`TEAM` in `macho.rb`).

## The signer's token

The tap reaches the signer with the secret `SIGNER_TOKEN`. It can start, read
and cancel runs of `sunfmin/tap-signer`, no more: whoever held it could only
have a public tag signed. GitHub ends a fine-grained token on the day chosen
when it is made, and a release then fails saying so. To make or renew it:

1. As sunfmin, open <https://github.com/settings/personal-access-tokens/new>:
   resource owner `sunfmin`, only the repository `sunfmin/tap-signer`,
   repository permission Actions read and write, nothing else (GitHub adds
   Metadata read by itself).
2. `gh secret set SIGNER_TOKEN -R sunfmin/homebrew-tap`, and paste it when asked.
3. Run the failed release again, then revoke the old token.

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
`SHA256SUMS`, and waits up to 40 minutes for them: the tool's own build can
wait long for a runner. Formulas without these placeholders pass through
unchanged.
The AtomGit mirror rewrites both origins and checks each archive against
its own hash.

## Docfit, Slimfit and Truefit

For these three tools, `release.yml` also calls `fit.yml` at the tool's
tag. Read-only jobs test and package the CLI on Linux x86_64, Linux
arm64 and Windows x64. The release job downloads the three archives
and checks each recorded source commit against the signer's `SOURCE`.
`fit-formula.sh` fills the two Linux hashes in the formula and writes
`SOURCE.txt` and `SHA256SUMS` for the tap release. Each archive contains
one executable at its root. Scoop uses the Windows ZIP and checksums.
The tool repositories also call the build workflow to test pull requests.
