class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, answers in words on stdout and in JSON with `--json`, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.89"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.89/tide-cli-0.1.89-macos-arm64.tar.gz"
    sha256 "b5e9713a24c8b06798ca7464cf13792466910332bc4c108d7d6bcf7231ff90d1"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.89/tide-cli-0.1.89-linux-arm64.tar.gz"
      sha256 "95295d0d7080abdc2da307589cb3e716df230c2ea2a31f1076be2671d4451262"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.89/tide-cli-0.1.89-linux-x86_64.tar.gz"
      sha256 "a3db61f7f87371dba1bbb19631e723053fe1b123bada0fdd1faae5a35dbe5258"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
