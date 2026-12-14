class AgentCli < Formula
  # audience: agent
  # agent-when: Use when the user wants to build or design a new CLI or command-line tool, whatever it does and whether or not they mention agents or Rust, wants a new subcommand, or is deciding a CLI's output, errors, help or release. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.92"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.92/agent-cli-0.1.92-macos-universal.tar.gz"
    sha256 "56b2f983abd2b213e72b8aa8efd6f2e78ba3790ac7895e2845c72c1f6fd3ebfc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.92/agent-cli-0.1.92-linux-arm64.tar.gz"
      sha256 "55c099d2f0b2693159e6b70761d1cc0c660fdc179a74dbc404c3f9b2c78ff451"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.92/agent-cli-0.1.92-linux-x86_64.tar.gz"
      sha256 "60fef2db340bfb0a03d7e7f63194920168479f05a4ac984b7dd759398d06f2a8"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
