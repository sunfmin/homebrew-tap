class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, answers in words on stdout and in JSON with `--json`, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.87"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.87/tide-cli-0.1.87-macos-arm64.tar.gz"
    sha256 "371492310a81d2b4083e5474064f9cea94f454dee9393484d84befa7505c5a57"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.87/tide-cli-0.1.87-linux-arm64.tar.gz"
      sha256 "fe79056d9212dd565f7fed407af70aeaee6376b90c5314e7c3d6505e52d477c9"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.87/tide-cli-0.1.87-linux-x86_64.tar.gz"
      sha256 "1c6784ce04836282fceb4b5310d66c7bbc8d76a46f0a4b3367d200090605ed06"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
