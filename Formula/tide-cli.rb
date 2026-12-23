class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.79"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.79/tide-cli-0.1.79-macos-arm64.tar.gz"
    sha256 "c9c33b5dcb1705004d18e168554fdef7245e13b6d0886f9b69515caa028a5f3c"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.79/tide-cli-0.1.79-linux-arm64.tar.gz"
      sha256 "a172f850a489120970ab0e8c03590db6a25d28937f5612d944cb69e6c6fb7ee4"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.79/tide-cli-0.1.79-linux-x86_64.tar.gz"
      sha256 "f2fa9a525bfe80c030007fae706579ae8409b72602f48b191dca30ca6f02142a"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
