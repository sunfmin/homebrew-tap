class TideCli < Formula
  # audience: agent
  # agent-when: Use when a task builds, designs, changes or fixes a CLI or command-line tool written in MoonBit (a repo with a `tide-cli.toml` holds one), be it a new tool, a new or changed subcommand, or its output, errors, help, `doctor`, tests, `gate.sh` or release. How every command-line tool (CLI) written in MoonBit is built here — read first by an AI agent, with pure packages proved by `moon prove`, a thin effect package, help as the only manual, one JSON object on stdout, no state in the process. Load it together with any general design skill, since it fixes the structure those leave open.
  desc "Rules and generator for MoonBit CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/tide-cli"
  version "0.1.82"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-cli-v0.1.82/tide-cli-0.1.82-macos-arm64.tar.gz"
    sha256 "d0f390604ddf9a26f752f3830d6ba3d08b84863508a3552ad1d2602137aed941"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.82/tide-cli-0.1.82-linux-arm64.tar.gz"
      sha256 "e51d6b3d310bcc31c060d2b9710d4157c28e62cfdcebd905e5dd9cefb64de2f9"
    end
    on_intel do
      url "https://github.com/sunfmin/tide-cli/releases/download/v0.1.82/tide-cli-0.1.82-linux-x86_64.tar.gz"
      sha256 "621823dacc0b9a4f082c73f95ed09a73f9d8059736396e49528e2f44f5f535b2"
    end
  end

  def install
    bin.install "tide-cli"
  end

  test do
    assert_equal "tide-cli #{version}", shell_output("#{bin}/tide-cli --version").strip
  end
end
