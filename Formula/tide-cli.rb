class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.72"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.72/tide-cli-0.1.72-macos-arm64.tar.gz"
    sha256 "3ccb39ab826dc1fc17d64200ca1c332624bc35b895baaa2a73d5854c24290c05"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.72/tide-cli-0.1.72-linux-arm64.tar.gz"
      sha256 "182be36e735b7aa5811f0137ed913ce4539b268b1bb5d900c5bdbd0e39d4198b"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.72/tide-cli-0.1.72-linux-x86_64.tar.gz"
      sha256 "b831a4a2300333f31a144661eca4d7eed8c9f0750d7eaefa87416b1987ebb741"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
