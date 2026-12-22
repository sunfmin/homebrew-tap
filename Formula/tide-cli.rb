class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.76"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.76/tide-cli-0.1.76-macos-arm64.tar.gz"
    sha256 "4a0f2664346fc739d99d3b264086d7a4197c7c4c86192dc53971d8de4acbf7cf"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.76/tide-cli-0.1.76-linux-arm64.tar.gz"
      sha256 "1bb6ee0be7a9bc9ad1db797a5c01ff8da8d60eb4d780c33b448349a9aa0908be"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.76/tide-cli-0.1.76-linux-x86_64.tar.gz"
      sha256 "077aa599a870b9c8bd77031e028ef71501f6f3db43af68674f34cf6694e6dfa4"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
