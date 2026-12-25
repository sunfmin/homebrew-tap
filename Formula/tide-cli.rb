class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, answers in words on stdout and in JSON with `--json`, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.85"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.85/tide-cli-0.1.85-macos-arm64.tar.gz"
    sha256 "ec44f821b1b5eafd60e76843e57f975d8e7db2dcfe9c66bd67f4e361e5c25e90"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.85/tide-cli-0.1.85-linux-arm64.tar.gz"
      sha256 "9816c8647d08f794a057fa3f3285d3e8fd514bccc8a1d14104b77387a27cafc3"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.85/tide-cli-0.1.85-linux-x86_64.tar.gz"
      sha256 "7dacbc9f14446228ee495b601a7c789650a944b789bce558d21eda5c03620bf1"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
