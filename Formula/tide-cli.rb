class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.75"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.75/tide-cli-0.1.75-macos-arm64.tar.gz"
    sha256 "40d14f2f11be838d697d6391ec1a0bee2ac366015b46cc2b6998b46030251cab"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.75/tide-cli-0.1.75-linux-arm64.tar.gz"
      sha256 "6f562d134067f088ad520f72bda58a0d602e0bd34496d8ec79b409451905e9df"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.75/tide-cli-0.1.75-linux-x86_64.tar.gz"
      sha256 "64095c076323a4f45c9727b801ebddcb47f7a5b9ff36378260d1748a6d757a45"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
