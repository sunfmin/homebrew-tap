class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.83"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.83/tide-cli-0.1.83-macos-arm64.tar.gz"
    sha256 "c87ccec6fb44d0aab122247081379533fec5fed3426e8e84e21921167b7ed429"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.83/tide-cli-0.1.83-linux-arm64.tar.gz"
      sha256 "b5c3c5b7c58d3de2284c41d6064a96f68cf791ad298f97f2217a525d87a57db5"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.83/tide-cli-0.1.83-linux-x86_64.tar.gz"
      sha256 "e12c041f1ec803f439809868e1d6e55d6fa03edee577cca6a676dee7edeee055"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
