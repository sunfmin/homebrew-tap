class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.73"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.73/tide-cli-0.1.73-macos-arm64.tar.gz"
    sha256 "21f7248ed3bd3c6433967b8ff9e3f281d169bdda8db757dba1f51471fc7157ac"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.73/tide-cli-0.1.73-linux-arm64.tar.gz"
      sha256 "946826c4cd91f953729968f10678d1b50383d04c9c5d10bb4fd5afa18e189367"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.73/tide-cli-0.1.73-linux-x86_64.tar.gz"
      sha256 "3448fe4befddbf84936b4f053138c1d29024a2c477ba1bfcfa6acc25e984c744"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
