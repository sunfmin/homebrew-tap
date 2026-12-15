class AgentCli < Formula
  # audience: agent
  # agent-when: Use when the user wants to build or design a new CLI or command-line tool, whatever it does and whether or not they mention agents or Rust, wants a new subcommand, or is deciding a CLI's output, errors, help or release. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.100"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.100/agent-cli-0.1.100-macos-universal.tar.gz"
    sha256 "f67e0ffb5605ef2c7a5bb7e025dc2a151ad465db8486fdf860ec5bbffb79225c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.100/agent-cli-0.1.100-linux-arm64.tar.gz"
      sha256 "18a8d7e086e008ae88bdac607195950b14b81a60b423fedf02e1a7a18df0760f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.100/agent-cli-0.1.100-linux-x86_64.tar.gz"
      sha256 "664ea024288145180af951629a31047e94a69c886da41b37ca35a25a6863c930"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
