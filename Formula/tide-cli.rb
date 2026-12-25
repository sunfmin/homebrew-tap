class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, answers in words on stdout and in JSON with `--json`, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.86"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.86/tide-cli-0.1.86-macos-arm64.tar.gz"
    sha256 "087f8080bc527c95a5811a5dfb1aa3d786abaa20cf85f4acb5ead233024d15ff"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.86/tide-cli-0.1.86-linux-arm64.tar.gz"
      sha256 "20c5ca0290b1eb7d76f8a032befd4f3797daee577d10a31686010bb834c4b297"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.86/tide-cli-0.1.86-linux-x86_64.tar.gz"
      sha256 "835c25bbbee6229f1eae5529c631d397aa3769fb3d047ab7ea5d3bb0d4502ec8"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
