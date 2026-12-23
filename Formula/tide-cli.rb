class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.78"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.78/tide-cli-0.1.78-macos-arm64.tar.gz"
    sha256 "02ec1cf672d6a530c0c1fb402dfdbcd759ea42428958885d1fa69730d79a564b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.78/tide-cli-0.1.78-linux-arm64.tar.gz"
      sha256 "77b54d25a3c414057f6b07f62faff648be7bb86e78cf0c3547b57856c9cd0714"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.78/tide-cli-0.1.78-linux-x86_64.tar.gz"
      sha256 "0acdf93e913d6f49021287786d47ae0665daa404464dd88a92916d0a85807813"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
