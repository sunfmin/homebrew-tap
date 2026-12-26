class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, answers in words on stdout and in JSON with `--json`, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.88"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.88/tide-cli-0.1.88-macos-arm64.tar.gz"
    sha256 "fb37f8fe7eabb594410383e1793ccb7d674b9296c5ab9ae74b106e2801964b59"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.88/tide-cli-0.1.88-linux-arm64.tar.gz"
      sha256 "ce0fb16acc955dc926f9db5347c3b92860a17b03f39f12e4151c55c8e340dad4"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.88/tide-cli-0.1.88-linux-x86_64.tar.gz"
      sha256 "04edef9bb6d6c58b2c3a4071be1cdd1bf816dfe081deb58766be83de88de45f0"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
