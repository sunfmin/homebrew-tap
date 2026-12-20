class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.68"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.68/tide-cli-0.1.68-macos-arm64.tar.gz"
    sha256 "361ce77950e91e5d5af27eb3ad80904b3f54d2d723fd2b6e5ef978e313aaccf5"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.68/tide-cli-0.1.68-linux-arm64.tar.gz"
      sha256 "046fabf31805d3dd0f57c991e4d3d25c6e7fb02f3eb89daece311987c5742fe6"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.68/tide-cli-0.1.68-linux-x86_64.tar.gz"
      sha256 "f9af1dc19ee9e2cd51e61fc740b0c4d46a57077523e4c0e9d27d7688fa648283"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
