class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.80"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.80/tide-cli-0.1.80-macos-arm64.tar.gz"
    sha256 "90ea4027d7b5efb5717bbf34542cce3af3fcfbc9908c93594dfde8de9b59115b"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.80/tide-cli-0.1.80-linux-arm64.tar.gz"
      sha256 "ddaf4971210252d1152e4902cee984125954a2b41d8d09419d4323fb78268e7f"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.80/tide-cli-0.1.80-linux-x86_64.tar.gz"
      sha256 "120cef8493eb3572ae355ff5c2e8046b51ff159ee3efc61d654c0cae7bb8a52e"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
