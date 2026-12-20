class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.70"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.70/tide-cli-0.1.70-macos-arm64.tar.gz"
    sha256 "cb37cf1d56860ac8a9476831859e5d3069cc94ad27deadc952db74e25524a66a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.70/tide-cli-0.1.70-linux-arm64.tar.gz"
      sha256 "3437c4a8473473c016de0f8a0f7015fc527afa3d71cbfa6d0866618f633b8085"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.70/tide-cli-0.1.70-linux-x86_64.tar.gz"
      sha256 "01dc8550f0b0c35f60c553824496c571400fb1bcb09cb71f81ea50d07b4605ff"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
