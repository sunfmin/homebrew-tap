class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.81"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.81/tide-cli-0.1.81-macos-arm64.tar.gz"
    sha256 "5b306892d846a444362d467876c303ed1dbcc6c69ab679d1d72cd708bd31bec3"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.81/tide-cli-0.1.81-linux-arm64.tar.gz"
      sha256 "ab81e07331a113d7fae4129c8f3fba4a20f8788d6d5c8b25cd58485b47149d15"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.81/tide-cli-0.1.81-linux-x86_64.tar.gz"
      sha256 "70e5438934343860621658a477f59b43eb6fd651b4adc25419c22b90fe8a1d17"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
