class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.71"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.71/tide-cli-0.1.71-macos-arm64.tar.gz"
    sha256 "f13ead60ed9df38af38a51a743b8cada80399c2aecd96a711460bd023f9fc0f5"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.71/tide-cli-0.1.71-linux-arm64.tar.gz"
      sha256 "72083e293d32914837f298fc6d935d85d897ed915309ec9309d80a932a30e0a9"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.71/tide-cli-0.1.71-linux-x86_64.tar.gz"
      sha256 "f6458918626a735d69c5427393048e7715ecc4c355151fa8a7075a9cd6db4f8c"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
