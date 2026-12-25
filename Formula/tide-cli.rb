class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, answers in words on stdout and in JSON with `--json`, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.84"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.84/tide-cli-0.1.84-macos-arm64.tar.gz"
    sha256 "804a9d7b7b2288e87a0d53557da80e69a338a4b6a07ff9c03fa3ca63e365ef28"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.84/tide-cli-0.1.84-linux-arm64.tar.gz"
      sha256 "caf8d0f5522a4c0487326d76db583724bf1ebfc5751cde6591389b3fdb554dc7"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.84/tide-cli-0.1.84-linux-x86_64.tar.gz"
      sha256 "651a11c33291fdc4a78d1500d612394a06bb0380e06ea0b0b36701efd5eb20c1"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
