class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.74"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.74/tide-cli-0.1.74-macos-arm64.tar.gz"
    sha256 "030681a2d095449eeb46116a03b96102869679f1616416cbb5ec3701de9a241e"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.74/tide-cli-0.1.74-linux-arm64.tar.gz"
      sha256 "b83304e9fdc982fea16893969a4c1afcc2a10aa14000ff1d05e18b5fef14215c"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.74/tide-cli-0.1.74-linux-x86_64.tar.gz"
      sha256 "1047ec911d5758e18fd29a61e1a0b52583dea86e5ba1e61971c23099b1314155"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
